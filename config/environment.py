
import os
import sys
from pathlib import Path
import importlib.util


def configure_environment():

    home = Path.home()

    paths = {
        "JAVA_HOME": Path(
            "/usr/lib/jvm/java-17-openjdk-amd64"
        ),
        "HADOOP_HOME": home / "hadoop-3.4.2",
        "HIVE_HOME": home / "apache-hive-4.0.1",
        "KAFKA_HOME": home / "kafka_2.13-3.9.2",
        "YCSB_HOME": home / "ycsb-0.17.0"
    }

    spark_spec = importlib.util.find_spec("pyspark")

    if spark_spec and spark_spec.origin:
        paths["SPARK_HOME"] = Path(
            spark_spec.origin
        ).resolve().parent

    executable_paths = []

    for variable, path in paths.items():

        if path.is_dir():

            os.environ[variable] = str(path)

            for folder in ["bin", "sbin"]:

                executable_dir = path / folder

                if executable_dir.is_dir():
                    executable_paths.append(
                        str(executable_dir)
                    )

    os.environ["HADOOP_CONF_DIR"] = str(
        paths["HADOOP_HOME"] / "etc" / "hadoop"
    )

    os.environ["PYSPARK_PYTHON"] = sys.executable

    current_paths = os.environ.get(
        "PATH", ""
    ).split(os.pathsep)

    os.environ["PATH"] = os.pathsep.join(
        dict.fromkeys(
            executable_paths + current_paths
        )
    )

    return paths
