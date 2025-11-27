<%@ page isELIgnored="true" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Biblioteca V2</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">

    <style>
        :root {
            --primary: #4a90e2;
            --primary-dark: #357ABD;

            --bg: #f5f7fa;
            --text: #333;
            --card-bg: #fff;
            --border: #d9d9d9;
            --table-header: #e9eef5;

            --radius: 8px;
            --shadow: 0 2px 6px rgba(0,0,0,0.08);
        }

        .dark {
            --bg: #1e1e1e;
            --text: #e8e8e8;
            --card-bg: #2a2a2a;
            --border: #444;
            --table-header: #333;
            --shadow: 0 2px 6px rgba(0,0,0,0.4);
        }

        body {
            font-family: "Poppins", sans-serif;
            background: var(--bg);
            margin: 40px;
            color: var(--text);
            transition: background .3s, color .3s;
        }

        h1 { margin-bottom: 20px; font-size: 32px; font-weight: 600; }
        h3 { margin-bottom: 10px; }

        input {
            padding: 10px;
            margin: 5px;
            border: 1px solid var(--border);
            border-radius: var(--radius);
            background: var(--card-bg);
            color: var(--text);
        }

        input:focus {
            border-color: var(--primary);
            box-shadow: 0 0 4px rgba(74,144,226,0.4);
        }

        button {
            padding: 10px 16px;
            margin: 5px;
            border: none;
            border-radius: var(--radius);
            background: var(--primary);
            color: white;
            cursor: pointer;
            transition: .2s;
            font-weight: 500;
        }

        button:hover { background: var(--primary-dark); }

        #darkToggle {
            float: right;
            background: #333;
            color: white;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background: var(--card-bg);
            border-radius: var(--radius);
            overflow: hidden;
            box-shadow: var(--shadow);
        }

        th {
            background: var(--table-header);
            padding: 12px;
            text-align: left;
        }

        td {
            padding: 12px;
            border-bottom: 1px solid var(--border);
        }

        tr:hover td { background: rgba(74,144,226,0.08); }

        #editarDiv {
            background: var(--card-bg);
            border: 1px solid var(--border);
            padding: 20px;
            width: 320px;
            border-radius: var(--radius);
            box-shadow: var(--shadow);
            display: none;
        }
    </style>
</head>
<body>

<button id="darkToggle" onclick="toggleDarkMode()">🌙 Dark Mode</button>

<h1>Biblioteca</h1>

<h3>Adicionar livro</h3>
<div>
    <input id="nome" placeholder="Nome do livro">
    <input id="autor" placeholder="Autor">
    <input id="data" type="date">
    <input id="genero" placeholder="Gênero">
    <button onclick="adicionar()">Adicionar</button>
</div>

<h3>Buscar livro</h3>
<div>
    <input id="buscaNome" placeholder="Digite o nome">
    <button onclick="buscar()">Buscar</button>
    <button onclick="carregar()">Limpar</button>
</div>

<h3>Lista de livros</h3>
<table id="tabela">
    <thead>
        <tr>
            <th>UUID</th>
            <th>Nome</th>
            <th>Autor</th>
            <th>Data</th>
            <th>Gênero</th>
            <th>Ações</th>
        </tr>
    </thead>
    <tbody></tbody>
</table>

<div id="editarDiv">
    <h3>Editar Livro</h3>

    <label>Nome</label><br>
    <input id="editNome"><br>

    <label>Autor</label><br>
    <input id="editAutor"><br>

    <label>Data de lançamento</label><br>
    <input id="editData" type="date"><br>

    <label>Gênero</label><br>
    <input id="editGenero"><br>

    <button onclick="salvarEdicao()">Salvar</button>
    <button onclick="cancelarEdicao()">Cancelar</button>

    <input type="hidden" id="editId">
</div>

<script>
    const API = "http://localhost:8081/api/livros";


    function carregar() {
        fetch(API)
            .then(r => r.json())
            .then(livros => {
                const tbody = document.querySelector("tbody");
                tbody.innerHTML = "";

                livros.forEach(l => {
                    tbody.innerHTML += `
                        <tr>
                            <td>${l.id}</td>
                            <td>${l.nome}</td>
                            <td>${l.autor}</td>
                            <td>${l.dataLancamento}</td>
                            <td>${l.genero}</td>
                            <td>
                                <button onclick="editar('${l.id}', '${l.nome}', '${l.autor}', '${l.dataLancamento}', '${l.genero}')">Editar</button>
                                <button onclick="remover('${l.id}')">Excluir</button>
                            </td>
                        </tr>
                    `;
                });
            });
    }

    function adicionar() {
        const livro = {
            nome: nome.value,
            autor: autor.value,
            dataLancamento: data.value,
            genero: genero.value
        };

        fetch(API, {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify(livro)
        }).then(() => carregar());

        nome.value = "";
        autor.value = "";
        data.value = "";
        genero.value = "";

        nome.focus();
    }

    function remover(id) {
        fetch(`${API}/${id}`, { method: "DELETE" })
            .then(() => carregar());
    }

    function editar(id, nome, autor, data, genero) {
        document.getElementById("editarDiv").style.display = "block";

        editId.value = id;
        editNome.value = nome;
        editAutor.value = autor;
        editData.value = data;
        editGenero.value = genero;
    }

    function cancelarEdicao() {
        document.getElementById("editarDiv").style.display = "none";
    }

    function salvarEdicao() {
        const livroAtualizado = {
            nome: editNome.value,
            autor: editAutor.value,
            dataLancamento: editData.value,
            genero: editGenero.value
        };

        fetch(`${API}/${editId.value}`, {
            method: "PUT",
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify(livroAtualizado)
        }).then(() => {
            carregar();
            cancelarEdicao();
        });
    }

    function buscar() {
        const nome = buscaNome.value;

        fetch(`${API}/buscar?nome=${encodeURIComponent(nome)}`)
            .then(r => r.json())
            .then(livros => {
                const tbody = document.querySelector("tbody");
                tbody.innerHTML = "";

                livros.forEach(l => {
                    tbody.innerHTML += `
                        <tr>
                            <td>${l.id}</td>
                            <td>${l.nome}</td>
                            <td>${l.autor}</td>
                            <td>${l.dataLancamento}</td>
                            <td>${l.genero}</td>
                            <td>
                                <button onclick="editar('${l.id}', '${l.nome}', '${l.autor}', '${l.dataLancamento}', '${l.genero}')">Editar</button>
                                <button onclick="remover('${l.id}')">Excluir</button>
                            </td>
                        </tr>
                    `;
                });
            });
    }

    function toggleDarkMode() {
        document.body.classList.toggle("dark");

        const btn = document.getElementById("darkToggle");
        btn.textContent = document.body.classList.contains("dark")
            ? "☀️ Light Mode"
            : "🌙 Dark Mode";
    }

    carregar();
</script>

</body>
</html>
