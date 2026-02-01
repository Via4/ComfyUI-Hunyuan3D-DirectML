import torch
import torch_directml

def check_directml():
    if not torch.cuda.is_available():
        print("CUDA n'est pas disponible sur ce système.")
    
    # Vérifier si DirectML est disponible
    try:
        dml = torch_directml.device()
        print(f"DirectML est disponible sur le périphérique: {dml}")
        print("Test de la création d'un tenseur avec DirectML...")
        x = torch.tensor([1, 2, 3], device=dml)
        print(f"Tenseur créé avec succès sur {x.device}")
        return True
    except Exception as e:
        print(f"Erreur lors de l'initialisation de DirectML: {e}")
        return False

if __name__ == "__main__":
    check_directml()
