FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src
COPY . .  
RUN dotnet publish "hello-docker.csproj" -o published/ -p:UseAppHost=false


FROM mcr.microsoft.com/dotnet/aspnet:10.0

# working directory
WORKDIR /app

# copy published files
COPY --from=build /src/published .

# Entry point
ENTRYPOINT [ "dotnet", "hello-docker.dll" ]



