<%@ Page Title="Cifrado César" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" 
    CodeBehind="Default.aspx.cs" Inherits="Cifrado_Cesar._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container">
        <!-- Header Principal -->
        <div class="text-center mb-5">
            <h1>GRUPO ENIGMA</h1>
            <p class="lead">Sistema Avanzado de Cifrado</p>
        </div>

        <div class="main-grid">
            <!-- Columna Principal -->
            <div class="main-content">
                <!-- Tarjeta Principal de Cifrado -->
                <div class="glass-card">
                    <div class="text-center mb-4">
                        <h3>🔐 Procesador de Texto</h3>
                        <p style="color: var(--gray);">Cifra o descifra tus mensajes con múltiples algoritmos</p>
                    </div>

                    <!-- Área de Texto -->
                    <div class="form-group">
                        <label for="txtTexto">📝 Tu Mensaje:</label>
                        <asp:TextBox ID="txtTexto" runat="server" TextMode="MultiLine" 
                            Rows="5" CssClass="form-control" 
                            placeholder="Escribe aquí el texto que deseas cifrar o descifrar..."></asp:TextBox>
                    </div>

                    <!-- Selector de Algoritmo -->
                    <div class="form-group">
                        <label for="ddlAlgoritmo">🔧 Algoritmo de Cifrado:</label>
                        <asp:DropDownList ID="ddlAlgoritmo" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlAlgoritmo_SelectedIndexChanged">
                            <asp:ListItem Text="Cifrado César" Value="cesar" Selected="True" />
                            <asp:ListItem Text="Cifrado Atbash" Value="atbash" />
                            <asp:ListItem Text="Cifrado Vigenère" Value="vigenere" />
                            <asp:ListItem Text="Cifrado XOR" Value="xor" />
                        </asp:DropDownList>
                    </div>

                    <div class="row">
                        <div class="col-md-6">
                            <!-- Desplazamiento (solo para César) -->
                            <asp:Panel ID="pnlDesplazamiento" runat="server">
                                <div class="form-group">
                                    <label for="txtDesplazamiento">🎯 Desplazamiento:</label>
                                    <asp:TextBox ID="txtDesplazamiento" runat="server" 
                                        TextMode="Number" CssClass="form-control" 
                                        min="1" max="25" value="3"></asp:TextBox>
                                    <small style="color: var(--gray);">Elije un número entre 1 y 25</small>
                                </div>
                            </asp:Panel>

                            <!-- Clave (solo para Vigenère y XOR) -->
                            <asp:Panel ID="pnlClave" runat="server" Visible="false">
                                <div class="form-group">
                                    <label for="txtClave">🔑 Clave:</label>
                                    <asp:TextBox ID="txtClave" runat="server" CssClass="form-control" 
                                        placeholder="Ingresa la clave..." MaxLength="50" />
                                    <small style="color: var(--gray);">
                                        <asp:Label ID="lblAyudaClave" runat="server" Text="Usa solo letras para Vigenère"></asp:Label>
                                    </small>
                                </div>
                            </asp:Panel>
                        </div>
                        <div class="col-md-6">
                            <!-- Acción -->
                            <div class="form-group">
                                <label>⚡ Acción:</label>
                                <asp:RadioButtonList ID="rblAccion" runat="server" RepeatDirection="Horizontal" CssClass="radio-list">
                                    <asp:ListItem Text="Cifrar" Value="cifrar" Selected="True" />
                                    <asp:ListItem Text="Descifrar" Value="descifrar" />
                                </asp:RadioButtonList>
                            </div>
                        </div>
                    </div>

                    <!-- Botones de Acción -->
                    <div class="text-center mt-4">
                        <asp:Button ID="btnProcesar" runat="server" Text="🔒 Procesar Mensaje" 
                            CssClass="btn btn-cifrar" OnClick="btnProcesar_Click" />
                        <asp:Button ID="btnLimpiar" runat="server" Text="🔄 Limpiar Todo" 
                            CssClass="btn btn-default" OnClick="btnLimpiar_Click" />
                    </div>
                </div>

                <!-- Panel de Resultados -->
                <asp:Panel ID="pnlResultado" runat="server" Visible="false" CssClass="glass-card">
                    <div class="text-center mb-4">
                        <h3>✅ Resultado del Procesamiento</h3>
                    </div>

                    <div class="row">
                        <div class="col-md-6">
                            <div class="result-section">
                                <label>📄 Texto Original:</label>
                                <div class="result-text">
                                    <asp:Label ID="lblOriginal" runat="server"></asp:Label>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="result-section">
                                <label>🔏 Texto Procesado:</label>
                                <div class="result-text">
                                    <asp:Label ID="lblResultado" runat="server"></asp:Label>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="text-center mt-4">
                        <div style="background: linear-gradient(45deg, var(--primary), var(--secondary)); color: white; padding: 1rem; border-radius: 10px; display: inline-block;">
                            <strong>📊 Información:</strong><br />
                            Algoritmo: <asp:Label ID="lblAlgoritmo" runat="server" style="font-weight: bold;"></asp:Label><br />
                            <asp:Label ID="lblDesplazamiento" runat="server" style="font-weight: bold;"></asp:Label><br />
                            Acción: <asp:Label ID="lblAccion" runat="server" style="font-weight: bold;"></asp:Label>
                        </div>
                    </div>
                </asp:Panel>

                <!-- Ejemplos -->
                <div class="glass-card">
                    <div class="text-center mb-4">
                        <h3>💡 Ejemplos para Probar</h3>
                        <p style="color: var(--gray);">Prueba estos ejemplos con diferentes algoritmos</p>
                    </div>

                    <div class="example-grid">
                        <div class="example-card">
                            <h5>🔒 Cifrado César (Desplazamiento 3)</h5>
                            <ul>
                                <li><strong>HOLA</strong> → <em style="color: var(--primary);">KROD</em></li>
                                <li><strong>abc</strong> → <em style="color: var(--primary);">def</em></li>
                                <li><strong>Bienvenido</strong> → <em style="color: var(--primary);">Elhqyhqgr</em></li>
                            </ul>
                        </div>
                        <div class="example-card">
                            <h5>🔄 Cifrado Atbash</h5>
                            <ul>
                                <li><strong>HOLA</strong> → <em style="color: var(--primary);">SLOZ</em></li>
                                <li><strong>abc</strong> → <em style="color: var(--primary);">zyx</em></li>
                                <li><strong>ZEBRA</strong> → <em style="color: var(--primary);">AVYIZ</em></li>
                            </ul>
                        </div>
                        <div class="example-card">
                            <h5>🔑 Cifrado Vigenère (Clave: KEY)</h5>
                            <ul>
                                <li><strong>HOLA</strong> → <em style="color: var(--primary);">ROSC</em></li>
                                <li><strong>MENSAJE</strong> → <em style="color: var(--primary);">WIQSWMK</em></li>
                            </ul>
                        </div>
                        <div class="example-card">
                            <h5>⚡ Cifrado XOR (Clave: secret)</h5>
                            <ul>
                                <li><strong>Hola123</strong> → <em style="color: var(--primary);">(caracteres especiales)</em></li>
                                <li><em>Nota: XOR produce caracteres no imprimibles</em></li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Columna Lateral - Integrantes -->
            <div class="sidebar">
                <div class="team-card">
                    <div class="text-center mb-4">
                        <h3>👥 Nuestro Equipo</h3>
                        <p style="color: var(--gray);">Grupo Enigma - Desarrollo</p>
                    </div>

                    <div class="team-grid">
                        <div class="team-member">
                            <img src="Images\rudy.jpg" alt="Rudy Cuaquira" class="member-photo" onerror="this.src='https://via.placeholder.com/60x60/2563eb/FFFFFF?text=RC'" />
                            <div class="member-info">
                                <div class="member-name">Rudy Cuaquira</div>
                                <div class="member-role">Líder</div>
                            </div>
                        </div>

                        <div class="team-member">
                            <img src="Images\susan.jpg" alt="Susan Clemente" class="member-photo" onerror="this.src='https://via.placeholder.com/60x60/7c3aed/FFFFFF?text=SC'" />
                            <div class="member-info">
                                <div class="member-name">Susan Clemente</div>
                                <div class="member-role">Diseñadora</div>
                            </div>
                        </div>

                        <div class="team-member">
                            <img src="Images\laura.jpg" alt="Laura Rivero" class="member-photo" onerror="this.src='https://via.placeholder.com/60x60/06b6d4/FFFFFF?text=LR'" />
                            <div class="member-info">
                                <div class="member-name">Laura Rivero</div>
                                <div class="member-role">Especialista</div>
                            </div>
                        </div>

                        <div class="team-member">
                            <img src="Images\carlos.jpg" alt="Carlos Balcazar" class="member-photo" onerror="this.src='https://via.placeholder.com/60x60/10b981/FFFFFF?text=CB'" />
                            <div class="member-info">
                                <div class="member-name">Carlos Balcazar</div>
                                <div class="member-role">Arquitecto</div>
                            </div>
                        </div>

                        <div class="team-member">
                            <img src="Images\samuel.jpg" alt="Samuel Poma" class="member-photo" onerror="this.src='https://via.placeholder.com/60x60/f59e0b/FFFFFF?text=SP'" />
                            <div class="member-info">
                                <div class="member-name">Samuel Poma</div>
                                <div class="member-role">Desarrollador</div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Card: Explicación de Algoritmos -->
                <div class="info-card">
                    <div class="text-center mb-4">
                        <h3>📚 Algoritmos Disponibles</h3>
                        <p style="color: var(--gray);">Características de cada método</p>
                    </div>

                    <div class="explanation-content">
                        <h4>🔐 Cifrado César</h4>
                        <p><strong>Simplicidad:</strong> Desplaza cada letra un número fijo de posiciones.</p>
                        <p><strong>Seguridad:</strong> Baja - Solo 25 claves posibles.</p>

                        <h4>🔄 Cifrado Atbash</h4>
                        <p><strong>Simplicidad:</strong> Invierte el alfabeto (A=Z, B=Y, etc.).</p>
                        <p><strong>Seguridad:</strong> Muy baja - Solo una clave posible.</p>

                        <h4>🔑 Cifrado Vigenère</h4>
                        <p><strong>Simplicidad:</strong> Usa una palabra clave para variar el desplazamiento.</p>
                        <p><strong>Seguridad:</strong> Media - Más seguro que César.</p>

                        <h4>⚡ Cifrado XOR</h4>
                        <p><strong>Simplicidad:</strong> Operación binaria bit a bit.</p>
                        <p><strong>Seguridad:</strong> Media - Depende de la longitud de la clave.</p>

                        <div class="formula">
                            <strong>💡 Consejo:</strong><br />
                            Para mensajes simples: César o Atbash<br />
                            Para mayor seguridad: Vigenère con clave larga
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>