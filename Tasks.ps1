$AllTasks = @()

while ($true){
    Write-Host "1-Ajouter une tâche"
    Write-Host "2-Voir les tâches"
    Write-Host "3-Supprimer une tâche"
    Write-Host "4-Modifier une tâche"
    Write-Host "7-Quitter"

    $choice = Read-Host "Veuiller choisir "

    if($choice -eq "1"){
        $task = Read-Host "Ecrire ta tâche"
        $AllTasks += $task
    
    }elseif ($choice -eq "2"){
        $AllTasks 
    
    }elseif ($choice -eq "3"){
        #Affiche les tâches numerotés 
        for ($i = 0 ; $i -lt $AllTasks.Count ; $i++){
            
            Write-Host "$($i+1) , $($AllTasks[$i])"
        }

        $index = Read-Host "Entrer la tâche à supprimer"
        
        $AllTasks =  $AllTasks | Where-Object {$_ -ne $AllTasks[$index -1]}
        Write-Host "Listes à jour : $AllTasks"
    
    }elseif ($choice -eq "4"){
        for( $i= 0 ; $i -lt $AllTasks.Count; $i++){
            Write-Host "$($i+1) , $($AllTasks[$i])"
        }
    
        $index = Read-Host "Entrer le numero de la tâche à modifier"
        $update = Read-Host "Nouvelle tâche" 
        $AllTasks[$index-1] = $update
        $AllTasks 

       
    }elseif ($choice -eq "7"){
        break
    }else {
        Write-Host "*****Demande non reconnu******"
    }
}
