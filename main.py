from fastapi import FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel
from typing import List, Dict, Any, Optional
from collections import defaultdict, deque

app = FastAPI()

# Need this for React dev server to work
app.add_middleware(
    CORSMiddleware,
    allow_origins=["http://localhost:3000", "http://localhost:3001"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# Request/Response models
class Node(BaseModel):
    id: str
    type: str
    position: Dict[str, float]
    data: Dict[str, Any]

class Edge(BaseModel):
    id: Optional[str] = None
    source: str
    target: str
    sourceHandle: Optional[str] = None
    targetHandle: Optional[str] = None

class PipelineRequest(BaseModel):
    nodes: List[Node]
    edges: List[Edge]

class PipelineResponse(BaseModel):
    num_nodes: int
    num_edges: int
    is_dag: bool

def is_dag(nodes: List[Dict], edges: List[Dict]) -> bool:
    """
    Check if pipeline is a DAG using topological sort.
    Returns False if there are cycles.
    """
    # Empty graph or no edges is always a DAG
    if not edges or not nodes:
        return True
    
    # Get all node IDs
    node_ids = {node['id'] for node in nodes}
    graph = defaultdict(list)
    in_degree = defaultdict(int)
    
    # Start with zero in-degree for all
    for nid in node_ids:
        in_degree[nid] = 0
    
    # Build the graph
    for edge in edges:
        src = edge.get('source')
        tgt = edge.get('target')
        
        # Only add if both nodes exist
        if src and tgt and src in node_ids and tgt in node_ids:
            graph[src].append(tgt)
            in_degree[tgt] += 1
    
    # Kahn's algorithm - start with nodes that have no incoming edges
    q = deque()
    for nid in node_ids:
        if in_degree[nid] == 0:
            q.append(nid)
    
    processed = 0
    
    while q:
        current = q.popleft()
        processed += 1
        
        # Process neighbors
        for neighbor in graph[current]:
            in_degree[neighbor] -= 1
            if in_degree[neighbor] == 0:
                q.append(neighbor)
    
    # If we processed all nodes, no cycles
    return processed == len(node_ids)

@app.get('/')
def read_root():
    return {'Ping': 'Pong'}

@app.post('/pipelines/parse', response_model=PipelineResponse)
def parse_pipeline(pipeline: PipelineRequest):
    try:
        # Convert to dicts for easier processing
        nodes_list = [node.dict() for node in pipeline.nodes]
        edges_list = [edge.dict() for edge in pipeline.edges]
        
        node_count = len(nodes_list)
        edge_count = len(edges_list)
        
        # Check for cycles
        dag_check = is_dag(nodes_list, edges_list)
        
        return PipelineResponse(
            num_nodes=node_count,
            num_edges=edge_count,
            is_dag=dag_check
        )
    except Exception as e:
        raise HTTPException(status_code=400, detail=f"Error: {str(e)}")
