using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BaleadasExpress
{
    public partial class Default : Page
    {
        private DataTable TablaPedido
        {
            get
            {
                if (ViewState["TablaPedido"] == null)
                {
                    DataTable dt = new DataTable();
                    dt.Columns.Add("Producto", typeof(string));
                    dt.Columns.Add("Cantidad", typeof(int));
                    dt.Columns.Add("PrecioUnitario", typeof(decimal));
                    dt.Columns.Add("Subtotal", typeof(decimal));
                    ViewState["TablaPedido"] = dt;
                }
                return (DataTable)ViewState["TablaPedido"];
            }
            set
            {
                ViewState["TablaPedido"] = value;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ActualizarFactura();
            }
        }

        private void AgregarProducto(string nombre, decimal precio, TextBox txtCantidad)
        {
            int cantidad = 1;
            int.TryParse(txtCantidad.Text, out cantidad);
            if (cantidad <= 0) cantidad = 1;

            DataTable dt = TablaPedido;
            bool existe = false;

            foreach (DataRow row in dt.Rows)
            {
                if (row["Producto"].ToString() == nombre)
                {
                    int cantActual = Convert.ToInt32(row["Cantidad"]) + cantidad;
                    row["Cantidad"] = cantActual;
                    row["Subtotal"] = cantActual * precio;
                    existe = true;
                    break;
                }
            }

            if (!existe)
            {
                dt.Rows.Add(nombre, cantidad, precio, cantidad * precio);
            }

            TablaPedido = dt;
            txtCantidad.Text = "1"; // Resetear la cantidad a 1
            ActualizarFactura();
        }

        private void ActualizarFactura()
        {
            gvFactura.DataSource = TablaPedido;
            gvFactura.DataBind();

            decimal subtotal = 0;
            foreach (DataRow row in TablaPedido.Rows)
            {
                subtotal += Convert.ToDecimal(row["Subtotal"]);
            }

            decimal isv = subtotal * 0.15m;
            decimal total = subtotal + isv;

            lblSubtotal.Text = string.Format("L. {0:N2}", subtotal);
            lblISV.Text = string.Format("L. {0:N2}", isv);
            lblTotal.Text = string.Format("L. {0:N2}", total);
        }

        // Botones de cada producto
        protected void btnAgregarSencilla_Click(object sender, EventArgs e) => AgregarProducto("Baleada Sencilla", 20.00m, txtCantSencilla);
        protected void btnAgregarHuevo_Click(object sender, EventArgs e) => AgregarProducto("Baleada Con Huevo", 30.00m, txtCantHuevo);
        protected void btnAgregarEspecial_Click(object sender, EventArgs e) => AgregarProducto("Baleada Especial", 50.00m, txtCantEspecial);
        protected void btnAgregarCafe_Click(object sender, EventArgs e) => AgregarProducto("Café Negro", 15.00m, txtCantCafe);
        protected void btnAgregarCafeLeche_Click(object sender, EventArgs e) => AgregarProducto("Café con Leche", 20.00m, txtCantCafeLeche);
        protected void btnAgregarJugo_Click(object sender, EventArgs e) => AgregarProducto("Refrescos Naturales", 25.00m, txtCantJugo);
        protected void btnAgregarRefresco_Click(object sender, EventArgs e) => AgregarProducto("Refresco Embotellado", 22.00m, txtCantRefresco);

        // Guardar pedido entregado en SQL Server
        protected void btnPedidoEntregado_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtNombreCliente.Text))
            {
                lblMensaje.CssClass = "alert alert-danger d-block no-print mb-3";
                lblMensaje.Text = "Ingrese el nombre del cliente.";
                lblMensaje.Visible = true;
                return;
            }

            if (TablaPedido.Rows.Count == 0)
            {
                lblMensaje.CssClass = "alert alert-warning d-block no-print mb-3";
                lblMensaje.Text = "Seleccione al menos un producto.";
                lblMensaje.Visible = true;
                return;
            }

            string connStr = ConfigurationManager.ConnectionStrings["ConexionBaleadas"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();
                SqlTransaction transaction = con.BeginTransaction();

                try
                {
                    // Insertar Cliente
                    string queryCliente = "INSERT INTO Clientes (NombreCliente) VALUES (@Nombre); SELECT SCOPE_IDENTITY();";
                    SqlCommand cmdCliente = new SqlCommand(queryCliente, con, transaction);
                    cmdCliente.Parameters.AddWithValue("@Nombre", txtNombreCliente.Text.Trim());
                    int clienteID = Convert.ToInt32(cmdCliente.ExecuteScalar());

                    // Calcular Total e Insertar Pedido
                    decimal subtotal = 0;
                    foreach (DataRow r in TablaPedido.Rows)
                    {
                        subtotal += Convert.ToDecimal(r["Subtotal"]);
                    }
                    decimal total = subtotal * 1.15m;

                    string queryPedido = "INSERT INTO Pedidos (ClienteID, Total, Estado) VALUES (@ClienteID, @Total, 'Entregado'); SELECT SCOPE_IDENTITY();";
                    SqlCommand cmdPedido = new SqlCommand(queryPedido, con, transaction);
                    cmdPedido.Parameters.AddWithValue("@ClienteID", clienteID);
                    cmdPedido.Parameters.AddWithValue("@Total", total);
                    int pedidoID = Convert.ToInt32(cmdPedido.ExecuteScalar());

                    // Insertar Detalle del Pedido
                    foreach (DataRow row in TablaPedido.Rows)
                    {
                        string queryDetalle = "INSERT INTO DetallePedidos (PedidoID, Producto, PrecioUnitario, Cantidad, Subtotal) VALUES (@PedidoID, @Producto, @Precio, @Cantidad, @Subtotal)";
                        SqlCommand cmdDetalle = new SqlCommand(queryDetalle, con, transaction);
                        cmdDetalle.Parameters.AddWithValue("@PedidoID", pedidoID);
                        cmdDetalle.Parameters.AddWithValue("@Producto", row["Producto"]);
                        cmdDetalle.Parameters.AddWithValue("@Precio", row["PrecioUnitario"]);
                        cmdDetalle.Parameters.AddWithValue("@Cantidad", row["Cantidad"]);
                        cmdDetalle.Parameters.AddWithValue("@Subtotal", row["Subtotal"]);
                        cmdDetalle.ExecuteNonQuery();
                    }

                    transaction.Commit();

                    lblMensaje.CssClass = "alert alert-success d-block no-print mb-3";
                    lblMensaje.Text = "¡Pedido guardado como 'Entregado'!";
                    lblMensaje.Visible = true;
                }
                catch (Exception ex)
                {
                    transaction.Rollback();
                    lblMensaje.CssClass = "alert alert-danger d-block no-print mb-3";
                    lblMensaje.Text = "Error al guardar en BD: " + ex.Message;
                    lblMensaje.Visible = true;
                }
            }
        }

        protected void btnLimpiar_Click(object sender, EventArgs e)
        {
            TablaPedido.Clear();
            txtNombreCliente.Text = string.Empty;
            lblMensaje.Visible = false;
            ActualizarFactura();
        }
    }
}