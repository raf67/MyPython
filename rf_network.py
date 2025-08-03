import socket
import subprocess
import json

class RFNetwork:
    def __init__(self, network_name="Desktop"):
        self.network_name = network_name
        self.local_ip = self.get_local_ip()
        
    def get_local_ip(self):
        try:
            s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
            s.connect(("8.8.8.8", 80))
            ip = s.getsockname()[0]
            s.close()
            return ip
        except:
            return "192.168.1.133"
    
    def get_network_info(self):
        return {
            "network_name": self.network_name,
            "local_ip": self.local_ip,
            "gateway": "192.168.1.254",
            "subnet": "255.255.255.0"
        }
    
    def ping_test(self, host="8.8.8.8"):
        try:
            result = subprocess.run(['ping', '-n', '1', host], 
                                  capture_output=True, text=True)
            return "Success" in result.stdout
        except:
            return False

if __name__ == "__main__":
    rf_net = RFNetwork("Desktop")
    info = rf_net.get_network_info()
    print(f"RF Network: {info['network_name']}")
    print(f"IP: {info['local_ip']}")
    print(f"Gateway: {info['gateway']}")
    print(f"Connectivity: {'OK' if rf_net.ping_test() else 'Failed'}")