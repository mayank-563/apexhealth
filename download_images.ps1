$imagesDir = "c:\Users\MAYANK KUMAR\Desktop\dentist\clinic 3\images"
New-Item -ItemType Directory -Force -Path $imagesDir

$images = @{
    "about-main.jpg" = "https://images.unsplash.com/photo-1519494026892-80bbd2d6fd0d?q=80&w=1000&auto=format&fit=crop"
    "about-floating.jpg" = "https://images.unsplash.com/photo-1579684385127-1ef15d508118?q=80&w=600&auto=format&fit=crop"
    "icu.jpg" = "https://images.unsplash.com/photo-1516549655169-df83a0774514?q=80&w=800&auto=format&fit=crop"
    "robotic-surgery.jpg" = "https://images.unsplash.com/photo-1551601651-2a8555f1a136?q=80&w=800&auto=format&fit=crop"
    "imaging.jpg" = "https://images.unsplash.com/photo-1530497610245-94d3c16cda28?q=80&w=800&auto=format&fit=crop"
    "doctor-sarah.jpg" = "https://images.unsplash.com/photo-1559839734-2b71ea197ec2?q=80&w=800&auto=format&fit=crop"
    "doctor-michael.jpg" = "https://images.unsplash.com/photo-1612349317150-e413f6a5b16d?q=80&w=800&auto=format&fit=crop"
    "doctor-emily.jpg" = "https://images.unsplash.com/photo-1594824436998-df40ee197b1d?q=80&w=800&auto=format&fit=crop"
    "doctor-david.jpg" = "https://images.unsplash.com/photo-1622253692010-333f2da6031d?q=80&w=800&auto=format&fit=crop"
    "patient-robert.jpg" = "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?q=80&w=200&auto=format&fit=crop"
    "patient-amanda.jpg" = "https://images.unsplash.com/photo-1544005313-94ddf0286df2?q=80&w=200&auto=format&fit=crop"
    "patient-marcus.jpg" = "https://images.unsplash.com/photo-1500648767791-00dcc994a43e?q=80&w=200&auto=format&fit=crop"
    "news-heart.jpg" = "https://images.unsplash.com/photo-1505576399279-565b52d4ac71?q=80&w=600&auto=format&fit=crop"
    "news-tech.jpg" = "https://images.unsplash.com/photo-1584362917165-526a968579e8?q=80&w=600&auto=format&fit=crop"
    "news-mental.jpg" = "https://images.unsplash.com/photo-1511174511562-5f7f18b874f8?q=80&w=600&auto=format&fit=crop"
    "modal-cardiology.jpg" = "https://images.unsplash.com/photo-1576091160550-2173dba999ef?q=80&w=800&auto=format&fit=crop"
    "hero-bg.jpg" = "https://images.unsplash.com/photo-1519494026892-80bbd2d6fd0d?q=80&w=2000&auto=format&fit=crop"
    "appointment-bg.jpg" = "https://images.unsplash.com/photo-1581056771107-24ca5f033842?q=80&w=1000&auto=format&fit=crop"
}

foreach ($key in $images.Keys) {
    $url = $images[$key]
    $dest = Join-Path $imagesDir $key
    Write-Host "Downloading $key..."
    Invoke-WebRequest -Uri $url -OutFile $dest
}
Write-Host "All images downloaded successfully."
