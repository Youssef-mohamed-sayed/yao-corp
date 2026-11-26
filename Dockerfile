FROM python:3.12-slim
RUN useradd -m -u 1001 yao
WORKDIR /opt/yao-corp
COPY app.py flag.txt ./
RUN chmod 444 flag.txt && chown -R root:root /opt/yao-corp
USER yao
ENV PORT=8080
EXPOSE 8080
CMD ["python3", "app.py"]
