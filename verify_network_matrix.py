#!/usr/bin/env python3
import socket
import sys
import logging
from typing import List

logging.basicConfig(
    level=logging.INFO,
    format="\033[1;35m%(asctime)s\033[0m | \033[1;36m[NET-DIAGNOSTIC]\033[0m %(message)s",
    datefmt="%H:%M:%S"
)
logger = logging.getLogger("NetMatrix")

class NetMatrixDiagnostic:
    def __init__(self, target_host: str = "127.0.0.1"):
        self.target_host = target_host

    def check_ports(self, port_list: List[int]) -> List[int]:
        conflicted_ports = []
        for port in port_list:
            if not (1 <= port <= 65535):
                logger.error(f"Structural Violation: Port value {port} out of standard network range.")
                continue
                
            with socket.socket(socket.AF_INET, socket.SOCK_STREAM) as sock:
                sock.settimeout(1.0)
                result = sock.connect_ex((self.target_host, port))
                if result == 0:
                    logger.warning(f"⚠️ Port Collision: System service currently occupying target port -> {port}")
                    conflicted_ports.append(port)
                else:
                    logger.info(f"Port verified clear and allocatable: {port}")
                    
        return conflicted_ports

if __name__ == "__main__":
    logger.info("Evaluating local environment infrastructure routes...")
    CRITICAL_PORTS = [8080, 9050, 5432]
    
    diagnostic = NetMatrixDiagnostic()
    collisions = diagnostic.check_ports(CRITICAL_PORTS)
    
    if collisions:
        logger.warning(f"Optimization Required. {len(collisions)} active listener traps found.")
    else:
        logger.info("\033[1;32m[SYSTEM CLEAN]\033[0m Egress interfaces and routing ports clear.")
