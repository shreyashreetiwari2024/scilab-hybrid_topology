clear;
clf;

NameOfNetwork='Ring Tree Star topology';
NetworkSize=26;
StartingNodes=[1 1 2 2 3 3 4 4 6 7 8 8 9 9 13 13 14 17 18 19 21 22 23 24 25 26]; 
EndingNodes=  [2 3 4 5 8 9 6 7 10 10 11 14 12 13 15 16 20 20 20 20 20 20 20 20 20 20]; 
XCoordinatesOfNode= [600 500 700 400 600 300 500 600 800 400 500 700 900 700 900 1000 600 800 500 700 900 600 800 650 700 750];
YCoordinatesOfNode= [1000 900 900 800 800 700 700 700 700 600 500 600 600 500 500 500 400 400 300 300 300 200 200 100 100 100]; 
[g1]=NL_G_MakeGraph(NameOfNetwork,NetworkSize,StartingNodes,EndingNodes,XCoordinatesOfNode,YCoordinatesOfNode)
WindowIndex=0;
[f1] = NL_G_ShowGraphNE(g1,0);
[f1] = NL_G_ShowGraphN(g1,1);
xtitle("Hybrid Topology","X-Node","Y-Node");

[ExtractNode,ExtractEdge]=NL_G_GraphSize(g1);
disp('Number of nodes:',ExtractNode); 
disp('Number of edges:',ExtractEdge);

ValidEdges = min(length(StartingNodes), length(EndingNodes));

disp("Number of Nodes: " + string(NetworkSize));
disp("Number of Edges: " + string(ValidEdges));

TargetNodes = [1 2 3 4 5 6 7]; 
NodeColor = 5; 
BorderThickness = 7;
NodeDiameter = 22;

[GraphHighlight, NodeVector] = NL_G_HighlightNodes(g1, TargetNodes, NodeColor, BorderThickness, NodeDiameter, 2);

TargetEdges = [1 2 3 4 5 6];
EdgeColor = 3; 
EdgeWidth = 5;
windowindex2 = 2;
[GraphHighlight, NodeVector] = NL_G_HighlightEdges(GraphHighlight, TargetEdges, EdgeColor, EdgeWidth, 3);

xtitle("Highlighted Network Topology", "X-Coordinate", "Y-Coordinate");

NodeDegrees = zeros(1, NetworkSize);

for i = 1:ValidEdges
    u = StartingNodes(i);
    v = EndingNodes(i);
    
    NodeDegrees(u) = NodeDegrees(u) + 1;
    NodeDegrees(v) = NodeDegrees(v) + 1;
end

for i = 1:NetworkSize
    disp("Node " + string(i) + " has " + string(NodeDegrees(i)) + " edges.");
end

[MaxEdges, MaxNodeID] = max(NodeDegrees);

disp("RESULT: The node with the maximum edges is Node " + string(MaxNodeID) ...
     + " with " + string(MaxEdges) + " edges.");
