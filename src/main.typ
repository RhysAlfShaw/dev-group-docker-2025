#import "@preview/typslides:1.2.6": *
#import "@preview/muchpdf:0.1.0": muchpdf

// Project configuration
#show: typslides.with(
  ratio: "16-9",
  theme: "dusky",
  font: "Fira Sans",
  link-style: "color",
)

#front-slide(
  title: "Docker: It works on my Machine",
  subtitle: [
    A Introduction to Reproducible Code
    ],
  authors: "Rhys Shaw",
  info: [
    #link("https://github.com/RhysAlfShaw/dev-group-docker-2025")
  ]
)

#title-slide("Wins!")
#title-slide("Issues")
#title-slide("News?")
#front-slide(
  title: "Docker: It works on my Machine",
  subtitle: [
    A Introduction to Reproducible Code
    ],
  authors: "Rhys Shaw",
  info: [
    #link("https://github.com/RhysAlfShaw/dev-group-docker-2025")
  ]
)

#slide(title: "It works on my Machine")[

  - Who has used or heard the phrase "It works on my machine"?


]

#slide(title: "It works on my Machine")[

  - Who has used or heard the phrase "It works on my machine"?

  - What does this mean?

]

#slide(title: "It works on my Machine")[

  - Who has used or heard the phrase "It works on my machine"?

  - What does this mean?

  - This is bad for reproducibility in Astrophysics.
]

#slide(title: "It works on my Machine")[

  - Who has used or heard the phrase "It works on my machine"?

  - What does this mean?

  - This is bad for reproducibility in Astrophysics.

  - Virtual environments like conda or venv are a good first step, but they don't solve the whole problem.
]

#slide(title:"What is Docker?")[
  The Shipping Container

  Before containers: chaos, different-sized boxes, things broke.

  After containers: A standard box. Doesn't matter what's inside (code, dependencies, OS files), it ships and runs identically everywhere.
  
]

#slide(title:"Core Concepts")[

- *Image*: A blueprint or template. It's a read-only snapshot of everything you need: OS, libraries, your code. (e.g., "Ubuntu 20.04 + Python 3.9 + Astropy 5.0 + my_script.py")

- *Container*: A running instance of an image. It's the "box" in action. It's lightweight, isolated, and disposable.

- *Dockerfile*: A plain text file. It lists the step-by-step instructions to build your image. This is the key to reproducibility.
]

#title-slide("Demo!")


#slide(title:"What to give it a go yourself?")[
  Have a go! Install Docker on you machine and try and create a ubuntu container.
  - Go to https://docs.docker.com/desktop/setup/install/mac-install/
  - check its installed correctly with 
  ```
  $ docker --version
  ```
  Now pull a ubuntu image and run it!
  ```
  docker run -it ubuntu bash
  ```
]

#slide(title:"Key Commands")[
Core Commands:
  #grid(columns: 2,
  column-gutter: 1em,
  [

- ``` docker --version``` 

Check if Docker is installed.

- ``` docker run hello-world```

Run a simple test container.

- ``` docker run -it ubuntu bash```

Start an interactive shell in a new Ubuntu container.

- ``` docker ps```

List running containers.

- ``` docker ps -a```

List all containers (running and exited).

- ``` docker stop <container_id>```

racefully stop a running container.

- ``` docker rm <container_id>```

Remove an exited container.

- ``` docker images```],
[

List all downloaded images.

- ``` docker rmi <image_id>```

Remove an image.

Building Your Own:

- ``` docker build -t my_image:verions_tag .```

Build an image from a Dockerfile in the current directory.

- ``` docker run -v $(pwd):/data my-astro-image:1.0 python /data/my_script.py```

Run your custom image, mounting local data.

Docker Compose (for multi-service apps):

- ``` docker-compose up -d --build```

Builds images and starts all services in the background.

- ``` docker-compose down```

])

]

#slide(title:"Docker Compose: managing multiple containers")[
  - A single docker-compose.yml to describe all your services:

  - Defines images, environment variables, volumns and network settings.

  - Makes deploying containers easy!
]

#slide(title:"What I use docker for!")[
  - Moving working code to HPC

  - Deploying a multiple service application. (Instrustry placement).
  
  - Development containers (write code in a docker container!).
  
  - Quickly building and deploying opensource tools (Its just docker-compose up).
  
  - Provide a reproducible environement for my code.
]

#slide(title:"Other container software")[
  Docker is not the only containerising software. There is also:
  - Sigularity (present on Isambard systems).
  - Containerd.
  - Podman.
  - and others...
]

#title-slide("AOB?")
#title-slide("Pub?")