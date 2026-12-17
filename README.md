\# SectorFlow Distributed



\## Project Overview



SectorFlow is a distributed ticket booking application developed

for the Data-Intensive Application Development final examination.



The main objective of this project is to investigate horizontal

partitioning and its impact on system performance, scalability

and reliability.



\## Main Topic



Horizontal Partitioning (Sharding)



\## Business Logic



The application will allow users to:



\- Select concert sectors

\- Purchase tickets

\- Refund tickets

\- Check available seats

\- Monitor ticket sales

\- View distributed system events



\## Technology Stack



\- Python

\- FastAPI

\- SQLite

\- Redis Streams

\- Docker

\- Docker Compose

\- HTML

\- CSS

\- JavaScript



\## Planned Architecture



The system will consist of seven services:



\- API Gateway

\- Shard 0

\- Shard 1

\- Shard 2

\- Shard 3

\- Redis

\- Worker



\## Partitioning Strategy



The application will distribute concert sectors across four

independent database shards using modulo-based partitioning.



Shard ID = Sector ID % 4



\## Development Background



This repository is a new implementation based on the earlier

SectorFlow prototype developed with AI assistance.

