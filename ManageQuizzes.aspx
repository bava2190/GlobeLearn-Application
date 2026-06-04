<%@ Page Title="GlobeLearn - Manage Quizzes" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ManageQuizzes.aspx.cs" Inherits="GlobeLearn.ManageQuizzes" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .management-container { font-family: Arial, sans-serif; margin-top: 10px; }
        .grid-section { margin-bottom: 30px; background: #fff; padding: 15px; border-radius: 6px; box-shadow: 0 2px 5px rgba(0,0,0,0.05); }
        .editor-section { background: #ffffff; padding: 25px; border-radius: 8px; border: 1px solid #e2e8f0; border-left: 5px solid #558D57; margin-top: 20px; }
        .form-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; margin-bottom: 20px; }
        .form-group { display: flex; flex-direction: column; margin-bottom: 15px; }
        .form-group label { font-weight: bold; margin-bottom: 6px; color: #333; }
        .form-control { padding: 8px; border: 1px solid #ccc; border-radius: 4px; font-size: 14px; width: 100%; }
        .options-panel { background: #f8f9fa; padding: 15px; border-radius: 6px; border: 1px dashed #cbd5e1; }
        .option-row { display: flex; align-items: center; gap: 15px; margin-bottom: 10px; }
        .option-radio { transform: scale(1.3); cursor: pointer; }
        .btn-group { margin-top: 20px; display: flex; gap: 10px; }
        .btn-act { padding: 10px 20px; font-weight: bold; border-radius: 4px; border: none; cursor: pointer; color: #fff; }
        .btn-add { background-color: #558D57; } .btn-add:hover { background-color: #3e6b3f; }
        .btn-update { background-color: #2980b9; } .btn-update:hover { background-color: #1f618d; }
        .btn-delete { background-color: #e74c3c; } .btn-delete:hover { background-color: #c0392b; }
        .btn-clear { background-color: #7f8c8d; } .btn-clear:hover { background-color: #626567; }
        .grid-view-style { width: 100%; border-collapse: collapse; margin-top: 10px; }
        .grid-view-style th { background-color: #558D57; color: white; padding: 10px; text-align: left; }
        .grid-view-style td { padding: 10px; border-bottom: 1px solid #e2e8f0; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="management-container">
        <h2 style="color: #2c3e50; margin-bottom: 20px;">Manage Quiz Bank Database</h2>
        
        <asp:Label ID="lblMessage" runat="server" Font-Bold="true" style="display:block; margin-bottom:15px;"></asp:Label>

        <div class="editor-section" style="margin-top: 0px; margin-bottom: 40px;">
            <span style="font-size: large; font-weight: bold; color: #558D57; display:block; margin-bottom:15px;">Question Configuration Workspace</span>
            
            <div class="form-grid">
                <div>
                    <div class="form-group">
                        <label>Target Module Country:</label>
                        <asp:DropDownList ID="ddlCountry" runat="server" CssClass="form-control"></asp:DropDownList>
                    </div>
                    <div class="form-group">
                        <label>Difficulty Tier:</label>
                        <asp:DropDownList ID="ddlDifficulty" runat="server" CssClass="form-control">
                            <asp:ListItem Value="Easy">Easy</asp:ListItem>
                            <asp:ListItem Value="Medium">Medium</asp:ListItem>
                            <asp:ListItem Value="Hard">Hard</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="form-group">
                        <label>Question Prompt Text:</label>
                        <asp:TextBox ID="txtQuestionText" runat="server" TextMode="MultiLine" Rows="4" CssClass="form-control"></asp:TextBox>
                    </div>
                </div>

                <div class="options-panel">
                    <label style="font-weight:bold; display:block; margin-bottom:10px; color:#2c3e50;">Quiz Answer Choices Options (Mark Correct Option)</label>
                    
                    <div class="option-row">
                        <asp:RadioButton ID="rbOpt1" runat="server" GroupName="CorrectOptionGroup" CssClass="option-radio" Checked="true" onclick="syncRadioButtons(this);" />
                        <asp:TextBox ID="txtOpt1" runat="server" placeholder="Option A prompt description" CssClass="form-control"></asp:TextBox>
                    </div>
                    <div class="option-row">
                        <asp:RadioButton ID="rbOpt2" runat="server" GroupName="CorrectOptionGroup" CssClass="option-radio" onclick="syncRadioButtons(this);" />
                        <asp:TextBox ID="txtOpt2" runat="server" placeholder="Option B prompt description" CssClass="form-control"></asp:TextBox>
                    </div>
                    <div class="option-row">
                        <asp:RadioButton ID="rbOpt3" runat="server" GroupName="CorrectOptionGroup" CssClass="option-radio" onclick="syncRadioButtons(this);" />
                        <asp:TextBox ID="txtOpt3" runat="server" placeholder="Option C prompt description" CssClass="form-control"></asp:TextBox>
                    </div>
                    <div class="option-row">
                        <asp:RadioButton ID="rbOpt4" runat="server" GroupName="CorrectOptionGroup" CssClass="option-radio" onclick="syncRadioButtons(this);" />
                        <asp:TextBox ID="txtOpt4" runat="server" placeholder="Option D prompt description" CssClass="form-control"></asp:TextBox>
                    </div>
                </div>
            </div>

            <div class="btn-group">
                <asp:Button ID="btnAdd" runat="server" Text="Add Question" OnClick="btnAdd_Click" CssClass="btn-act btn-add" />
                <asp:Button ID="btnUpdate" runat="server" Text="Update Details" OnClick="btnUpdate_Click" CausesValidation="false" CssClass="btn-act btn-update" />
                
                
                <asp:Button ID="btnDelete" runat="server" Text="Remove Prompt" OnClick="btnDelete_Click" CausesValidation="false" CssClass="btn-act btn-delete" 
                    OnClientClick="var txt = document.getElementById('MainContent_txtQuestionText'); if(!txt || txt.value.trim() === '') { return true; } else { return confirm('Are you sure you want to delete this question and all its choices?'); }" />
                
                <asp:Button ID="btnClear" runat="server" Text="Clear Form" OnClick="btnClear_Click" CssClass="btn-act btn-clear" />
            </div>
        </div>

        <div class="grid-section">
            <span style="font-size: large; font-weight: bold; color: #2c3e50;">Active Questions Registry</span>
            <asp:GridView ID="gvQuestions" runat="server" AutoGenerateColumns="False" DataKeyNames="QuestionId" 
                OnSelectedIndexChanged="gvQuestions_SelectedIndexChanged" CssClass="grid-view-style">
                <Columns>
                    <asp:CommandField ShowSelectButton="True" SelectText="Select/Edit" ControlStyle-ForeColor="#2980b9" ControlStyle-Font-Bold="true" />
                    <asp:BoundField DataField="QuestionId" HeaderText="ID" InsertVisible="False" ReadOnly="True" />
                    <asp:BoundField DataField="CountryName" HeaderText="Country" />
                    <asp:BoundField DataField="QuestionText" HeaderText="Question Prompt" />
                    <asp:BoundField DataField="Difficulty" HeaderText="Difficulty Level" />
                </Columns>
            </asp:GridView>
        </div>

    </div>

    <script type="text/javascript">
        function syncRadioButtons(selectedControl) {
            var inputs = document.getElementsByTagName("input");
            for (var i = 0; i < inputs.length; i++) {
                if (inputs[i].type === "radio" && inputs[i].id !== selectedControl.id) {
                    inputs[i].checked = false;
                }
            }
        }
    </script>
</asp:Content>