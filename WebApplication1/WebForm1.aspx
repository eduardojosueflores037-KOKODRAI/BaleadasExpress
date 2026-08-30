<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="BaleadasExpress.Default" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Baleadas Express - Sabor Catracho Tradicional</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet" />
    
    <style>
        :root {
            --dark-navy: #111827;
            --accent-gold: #c59b27;
            --hover-gold: #ab851e;
            --bg-light: #f3f4f6;
        }

        body {
            background-color: var(--bg-light);
            font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
            color: #1f2937;
        }

        /* Navbar */
        .navbar-custom {
            background-color: var(--dark-navy);
            padding: 1rem 2rem;
        }
        .navbar-brand-logo {
            width: 40px;
            height: 40px;
            background-color: var(--accent-gold);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #fff;
            font-size: 1.2rem;
            margin-right: 12px;
        }

        /* Hero Banner */
        .hero-banner {
            background: linear-gradient(rgba(17, 24, 39, 0.75), rgba(17, 24, 39, 0.85)), url('baleada-especial.jpg');
            background-size: cover;
            background-position: center;
            border-radius: 16px;
            color: white;
            padding: 4rem 3rem;
            margin-bottom: 2rem;
        }
        .btn-gold {
            background-color: var(--accent-gold);
            color: white;
            font-weight: 600;
            border: none;
            padding: 0.6rem 1.4rem;
            border-radius: 8px;
            transition: all 0.2s ease;
        }
        .btn-gold:hover {
            background-color: var(--hover-gold);
            color: white;
        }

        /* Card Styles */
        .card-menu {
            border: none;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.05);
            background: #fff;
            transition: transform 0.2s ease;
        }
        .card-menu:hover {
            transform: translateY(-2px);
        }
        .card-menu img {
            height: 200px;
            object-fit: cover;
        }
        .btn-navy {
            background-color: var(--dark-navy);
            color: white;
            font-weight: 500;
            border-radius: 6px;
        }
        .btn-navy:hover {
            background-color: #1f2937;
            color: white;
        }

        /* Factura / Sidebar */
        .sidebar-pedido {
            background: white;
            border-radius: 12px;
            padding: 1.5rem;
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.05);
            position: sticky;
            top: 20px;
        }

        /* Vista de impresión para la Fotocopia/Factura */
        @media print {
            body * { visibility: hidden; }
            #facturaSeccion, #facturaSeccion * { visibility: visible; }
            #facturaSeccion {
                position: absolute;
                left: 0;
                top: 0;
                width: 100%;
                box-shadow: none !important;
            }
            .no-print { display: none !important; }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <nav class="navbar navbar-expand-lg navbar-dark navbar-custom shadow-sm">
            <div class="container-fluid px-4">
                <a class="navbar-brand d-flex align-items-center" href="#">
                    <div class="navbar-brand-logo">
                        <i class="fa-solid fa-utensils"></i>
                    </div>
                    <div>
                        <div class="fw-bold fs-5 tracking-wide">BALEADAS EXPRESS</div>
                        <div class="text-muted small" style="font-size: 0.75rem; color: #9ca3af !important;">Sabor Catracho Tradicional</div>
                    </div>
                </a>
                <div class="collapse navbar-collapse justify-content-end">
                    <ul class="navbar-menu navbar-nav gap-3">
                        <li class="nav-item"><a class="nav-link active" href="#inicio">Inicio</a></li>
                        <li class="nav-item"><a class="nav-link" href="#menu">Ordenar</a></li>
                        <li class="nav-item"><a class="nav-link" href="#facturaSeccion">Hacer Factura</a></li>
                    </ul>
                </div>
            </div>
        </nav>

        <div class="container-fluid px-4 my-4">
            <div id="inicio" class="hero-banner shadow">
                <div class="col-lg-6">
                    <h1 class="display-5 fw-bold mb-3">Delicias Catrachas a Tu Gusto</h1>
                    <p class="lead mb-4" style="color: #e5e7eb;">Disfruta del auténtico sabor tradicional con tortillas hechas a mano al instante e ingredientes frescos de alta calidad.</p>
                    <a href="#menu" class="btn btn-gold">Ver Menú Completo</a>
                </div>
            </div>

            <div class="row g-4">
                <div id="menu" class="col-lg-8 no-print">
                    <h4 class="fw-bold mb-3 d-flex align-items-center gap-2">
                        <i class="fa-solid fa-utensils text-secondary fs-5"></i> Menú de Comidas y Bebidas
                    </h4>
                    
                    <div class="row row-cols-1 row-cols-md-2 g-4">
                        
                        <div class="col">
                            <div class="card card-menu h-100">
                                <img src="baleada-sencilla.jpg" class="card-img-top" alt="Baleada Sencilla" />
                                <div class="card-body d-flex flex-column justify-content-between">
                                    <div>
                                        <h5 class="fw-bold mb-1">Baleada Sencilla</h5>
                                        <p class="text-muted small mb-3">Frijoles fritos, mantequilla crema y queso rallado.</p>
                                    </div>
                                    <div>
                                        <h5 class="fw-bold text-dark mb-3">L. 20.00</h5>
                                        <div class="d-flex gap-2">
                                            <asp:TextBox ID="txtCantSencilla" runat="server" TextMode="Number" Text="1" min="1" CssClass="form-control text-center" Style="width: 70px;"></asp:TextBox>
                                            <asp:Button ID="btnAgregarSencilla" runat="server" Text="Agregar" CssClass="btn btn-navy w-100" OnClick="btnAgregarSencilla_Click" />
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="col">
                            <div class="card card-menu h-100">
                                <img src="baleada-huevo.jpg" class="card-img-top" alt="Baleada con Huevo" />
                                <div class="card-body d-flex flex-column justify-content-between">
                                    <div>
                                        <h5 class="fw-bold mb-1">Baleada Con Huevo</h5>
                                        <p class="text-muted small mb-3">Sencilla más huevo picado o estrellado al gusto.</p>
                                    </div>
                                    <div>
                                        <h5 class="fw-bold text-dark mb-3">L. 30.00</h5>
                                        <div class="d-flex gap-2">
                                            <asp:TextBox ID="txtCantHuevo" runat="server" TextMode="Number" Text="1" min="1" CssClass="form-control text-center" Style="width: 70px;"></asp:TextBox>
                                            <asp:Button ID="btnAgregarHuevo" runat="server" Text="Agregar" CssClass="btn btn-navy w-100" OnClick="btnAgregarHuevo_Click" />
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="col">
                            <div class="card card-menu h-100">
                                <img src="baleada-especial.jpg" class="card-img-top" alt="Baleada Especial" />
                                <div class="card-body d-flex flex-column justify-content-between">
                                    <div>
                                        <h5 class="fw-bold mb-1">Baleada Especial</h5>
                                        <p class="text-muted small mb-3">Frijoles, mantequilla, queso, huevo, carne y aguacate.</p>
                                    </div>
                                    <div>
                                        <h5 class="fw-bold text-dark mb-3">L. 50.00</h5>
                                        <div class="d-flex gap-2">
                                            <asp:TextBox ID="txtCantEspecial" runat="server" TextMode="Number" Text="1" min="1" CssClass="form-control text-center" Style="width: 70px;"></asp:TextBox>
                                            <asp:Button ID="btnAgregarEspecial" runat="server" Text="Agregar" CssClass="btn btn-navy w-100" OnClick="btnAgregarEspecial_Click" />
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="col">
                            <div class="card card-menu h-100">
                                <img src="cafe.jfif" class="card-img-top" alt="Café Negro" />
                                <div class="card-body d-flex flex-column justify-content-between">
                                    <div>
                                        <h5 class="fw-bold mb-1">Café Negro</h5>
                                        <p class="text-muted small mb-3">Café caliente aromático recién elaborado.</p>
                                    </div>
                                    <div>
                                        <h5 class="fw-bold text-dark mb-3">L. 15.00</h5>
                                        <div class="d-flex gap-2">
                                            <asp:TextBox ID="txtCantCafe" runat="server" TextMode="Number" Text="1" min="1" CssClass="form-control text-center" Style="width: 70px;"></asp:TextBox>
                                            <asp:Button ID="btnAgregarCafe" runat="server" Text="Agregar" CssClass="btn btn-navy w-100" OnClick="btnAgregarCafe_Click" />
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="col">
                            <div class="card card-menu h-100">
                                <img src="cafe con leche.jfif" class="card-img-top" alt="Café con Leche" />
                                <div class="card-body d-flex flex-column justify-content-between">
                                    <div>
                                        <h5 class="fw-bold mb-1">Café con Leche</h5>
                                        <p class="text-muted small mb-3">Café tradicional con leche cremosa.</p>
                                    </div>
                                    <div>
                                        <h5 class="fw-bold text-dark mb-3">L. 20.00</h5>
                                        <div class="d-flex gap-2">
                                            <asp:TextBox ID="txtCantCafeLeche" runat="server" TextMode="Number" Text="1" min="1" CssClass="form-control text-center" Style="width: 70px;"></asp:TextBox>
                                            <asp:Button ID="btnAgregarCafeLeche" runat="server" Text="Agregar" CssClass="btn btn-navy w-100" OnClick="btnAgregarCafeLeche_Click" />
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="col">
                            <div class="card card-menu h-100">
                                <img src="jugo.jfif" class="card-img-top" alt="Jugo Natural" />
                                <div class="card-body d-flex flex-column justify-content-between">
                                    <div>
                                        <h5 class="fw-bold mb-1">Refrescos Naturales</h5>
                                        <p class="text-muted small mb-3">Horchata, ensalada, tamarindo y nance.</p>
                                    </div>
                                    <div>
                                        <h5 class="fw-bold text-dark mb-3">L. 25.00</h5>
                                        <div class="d-flex gap-2">
                                            <asp:TextBox ID="txtCantJugo" runat="server" TextMode="Number" Text="1" min="1" CssClass="form-control text-center" Style="width: 70px;"></asp:TextBox>
                                            <asp:Button ID="btnAgregarJugo" runat="server" Text="Agregar" CssClass="btn btn-navy w-100" OnClick="btnAgregarJugo_Click" />
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="col">
                            <div class="card card-menu h-100">
                                <img src="refresco.jfif" class="card-img-top" alt="Refresco" />
                                <div class="card-body d-flex flex-column justify-content-between">
                                    <div>
                                        <h5 class="fw-bold mb-1">Refresco Embotellado</h5>
                                        <p class="text-muted small mb-3">Variedad de sodas frías a elección.</p>
                                    </div>
                                    <div>
                                        <h5 class="fw-bold text-dark mb-3">L. 22.00</h5>
                                        <div class="d-flex gap-2">
                                            <asp:TextBox ID="txtCantRefresco" runat="server" TextMode="Number" Text="1" min="1" CssClass="form-control text-center" Style="width: 70px;"></asp:TextBox>
                                            <asp:Button ID="btnAgregarRefresco" runat="server" Text="Agregar" CssClass="btn btn-navy w-100" OnClick="btnAgregarRefresco_Click" />
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                    </div>
                </div>

                <div class="col-lg-4">
                    <div id="facturaSeccion" class="sidebar-pedido">
                        <h4 class="fw-bold mb-3">Mi Pedido</h4>
                        <hr class="text-muted" />

                        <asp:Label ID="lblMensaje" runat="server" CssClass="alert alert-success d-block no-print" Visible="false"></asp:Label>

                        <div class="mb-3">
                            <label class="form-label text-muted small fw-bold">NOMBRE DEL CLIENTE</label>
                            <asp:TextBox ID="txtNombreCliente" runat="server" CssClass="form-control" Placeholder="Ej. Carlos Mendoza"></asp:TextBox>
                        </div>

                        <div class="my-3">
                            <asp:GridView ID="gvFactura" runat="server" AutoGenerateColumns="False" CssClass="table table-borderless table-sm">
                                <Columns>
                                    <asp:BoundField DataField="Producto" HeaderText="Producto" HeaderStyle-CssClass="text-muted small" />
                                    <asp:BoundField DataField="Cantidad" HeaderText="Cant." ItemStyle-HorizontalAlign="Center" HeaderStyle-CssClass="text-muted small text-center" />
                                    <asp:BoundField DataField="Subtotal" HeaderText="Total" DataFormatString="L. {0:N2}" ItemStyle-HorizontalAlign="Right" HeaderStyle-CssClass="text-muted small text-end" />
                                </Columns>
                                <EmptyDataTemplate>
                                    <div class="text-center text-muted py-4">No hay productos seleccionados.</div>
                                </EmptyDataTemplate>
                            </asp:GridView>
                        </div>

                        <div class="border-top pt-3">
                            <div class="d-flex justify-content-between text-muted small mb-1">
                                <span>Subtotal:</span>
                                <span><asp:Label ID="lblSubtotal" runat="server" Text="L. 0.00"></asp:Label></span>
                            </div>
                            <div class="d-flex justify-content-between text-muted small mb-2">
                                <span>ISV (15%):</span>
                                <span><asp:Label ID="lblISV" runat="server" Text="L. 0.00"></asp:Label></span>
                            </div>
                            <div class="d-flex justify-content-between align-items-center fw-bold fs-5 pt-2 border-top">
                                <span>Total a Pagar:</span>
                                <span><asp:Label ID="lblTotal" runat="server" Text="L. 0.00"></asp:Label></span>
                            </div>
                        </div>

                        <div class="d-grid gap-2 mt-4 no-print">
                            <asp:Button ID="btnPedidoEntregado" runat="server" Text="✔ Pedido Entregado (Guardar BD)" CssClass="btn btn-navy py-2 fw-bold" OnClick="btnPedidoEntregado_Click" />
                            <button type="button" class="btn btn-gold py-2 fw-bold" onclick="window.print();">
                                <i class="fa-solid fa-print me-1"></i> Imprimir Factura
                            </button>
                            <asp:Button  ID ="btnLimpiar" runat="server" Text="🗑 Eliminar Pedido" CssClass="btn btn-outline-danger btn-sm border-0 py-2" OnClick="btnLimpiar_Click" />
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </form>
</body>
</html>