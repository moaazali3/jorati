# Multi-stage Dockerfile for Jorati .NET 10 Web API
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src

# Copy csproj files and restore dependencies
COPY ["src/Jorati.Domain/Jorati.Domain.csproj", "src/Jorati.Domain/"]
COPY ["src/Jorati.Application/Jorati.Application.csproj", "src/Jorati.Application/"]
COPY ["src/Jorati.Infrastructure/Jorati.Infrastructure.csproj", "src/Jorati.Infrastructure/"]
COPY ["src/Jorati.Api/Jorati.Api.csproj", "src/Jorati.Api/"]

RUN dotnet restore "src/Jorati.Api/Jorati.Api.csproj"

# Copy full source tree and publish Release
COPY src/ src/
WORKDIR "/src/src/Jorati.Api"
RUN dotnet publish "Jorati.Api.csproj" -c Release -o /app/publish /p:UseAppHost=false

# Runtime image
FROM mcr.microsoft.com/dotnet/aspnet:10.0 AS final
WORKDIR /app

EXPOSE 8080
ENV ASPNETCORE_HTTP_PORTS=8080
ENV ASPNETCORE_ENVIRONMENT=Production

COPY --from=build /app/publish .

ENTRYPOINT ["dotnet", "Jorati.Api.dll"]
