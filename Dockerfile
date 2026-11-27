FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src

COPY ["Reservas/Reservas.csproj", "Reservas/"]
RUN dotnet restore "Reservas/Reservas.csproj"

COPY . .
WORKDIR "/src/Reservas"
RUN dotnet publish "Reservas.csproj" -c Release -o /app/publish /p:UseAppHost=false

FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS final
WORKDIR /app
COPY --from=build /app/publish .
ENTRYPOINT ["dotnet", "Reservas.dll"]
