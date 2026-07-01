# Prompt sugerido: refatoração segura

Refatore a ação AJAX `<NOME_DA_ACAO>` no sistema de estoque. Preserve o comportamento externo e o formato JSON esperado pelo JavaScript. Substitua SQL concatenado por prepared statements, valide tipos de `$_POST`, sanitize campos textuais, e use transação se houver múltiplas escritas dependentes. Não altere shortcodes, IDs HTML ou nomes de funções sem necessidade. Ao final, explique quais riscos foram reduzidos e quais testes manuais fazer no WordPress.
