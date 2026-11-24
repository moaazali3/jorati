# Multi-stage Dockerfile for Jorati .NET 10 Web API
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src

# Copy backend project files and restore dependencies
COPY ["backend/src/Jorati.Domain/Jorati.Domain.csproj", "backend/src/Jorati.Domain/"]
COPY ["backend/src/Jorati.Application/Jorati.Application.csproj", "backend/src/Jorati.Application/"]
COPY ["backend/src/Jorati.Infrastructure/Jorati.Infrastructure.csproj", "backend/src/Jorati.Infrastructure/"]
COPY ["backend/src/Jorati.Api/Jorati.Api.csproj", "backend/src/Jorati.Api/"]

RUN dotnet restore "backend/src/Jorati.Api/Jorati.Api.csproj"

# Copy backend source and publish
COPY backend/src/ backend/src/
WORKDIR "/src/backend/src/Jorati.Api"
RUN dotnet publish "Jorati.Api.csproj" -c Release -o /app/publish /p:UseAppHost=false

# Runtime image
FROM mcr.microsoft.com/dotnet/aspnet:10.0 AS final
WORKDIR /app

EXPOSE 8080
ENV ASPNETCORE_HTTP_PORTS=8080
ENV ASPNETCORE_ENVIRONMENT=Production

COPY --from=build /app/publish .

ENTRYPOINT ["dotnet", "Jorati.Api.dll"]
