Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4448606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:27:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=ncTONXek
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgldC-0004CY-HC; Thu, 24 Dec 2026 11:25:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xgldA-0004C7-L0
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 11:25:28 -0500
Received: from msg-2.mailo.com ([213.182.54.12] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xgld6-0000Hi-CM
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 11:25:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798129522; bh=vW038Yi1VH92LjpXdDZx7MeO0gypOkx/87xktLHXpos=;
 h=X-EA-Auth:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=ncTONXekp8zV0dZ/GNfa7tex2Ser5KzMqVSuu9TdSfv6pdW7bMG0od3g0c9wfJ0Pz
 XBa/ZcNsLs1IcdzCVXFPOSfTwJ3kAmU4aYkaFMYAA2PqOoQDR+siaW5D5FSQ4SSzkz
 YQNNHyfJ1v20KQLPkx9cnmuVtMV9aO332Ip5KE3Q=
Received: by be1-5.in.mailobj.net [192.168.91.15] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Thu, 24 Dec 2026 17:25:22 +0100 (CET)
X-EA-Auth: Ftha837ALYcq/e74bcoGgAghvHl2AMPG6QHXyizzlTZvnE73/tOIAzXM/X1hihvY1BNuaVik4MTIHoN1bTzTYOl5uiuXjWFu
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Subject: [PULL 07/14] target/xtensa: constify internal pointers in xtensa-isa
Date: Thu, 24 Dec 2026 17:24:46 +0100
Message-ID: <20261224162454.29493-8-philmd@mailo.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261224162454.29493-1-philmd@mailo.com>
References: <20261224162454.29493-1-philmd@mailo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.12; envelope-from=philmd@mailo.com;
 helo=mailo.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Max Filippov <jcmvbkbc@gmail.com>

Constify pointers to immutable data in structures defined in
xtensa-isa-internal.h. Constify users of these pointers. Add const to
the return value of the public function xtensa_opcode_funcUnit_use()
to keep const correctness.

Signed-off-by: Max Filippov <jcmvbkbc@gmail.com>
Tested-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Message-ID: <20261123092955.84910-1-jcmvbkbc@gmail.com>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 include/hw/xtensa/xtensa-isa.h      |  4 +--
 target/xtensa/xtensa-isa-internal.h | 36 ++++++++++-----------
 target/xtensa/xtensa-isa.c          | 50 ++++++++++++++---------------
 3 files changed, 45 insertions(+), 45 deletions(-)

diff --git a/include/hw/xtensa/xtensa-isa.h b/include/hw/xtensa/xtensa-isa.h
index a289531bdc8e..899e63ccb6e3 100644
--- a/include/hw/xtensa/xtensa-isa.h
+++ b/include/hw/xtensa/xtensa-isa.h
@@ -437,8 +437,8 @@ typedef struct xtensa_funcUnit_use_struct {
 
 int xtensa_opcode_num_funcUnit_uses(xtensa_isa isa, xtensa_opcode opc);
 
-xtensa_funcUnit_use *xtensa_opcode_funcUnit_use(xtensa_isa isa,
-                                                xtensa_opcode opc, int u);
+const xtensa_funcUnit_use *xtensa_opcode_funcUnit_use(xtensa_isa isa,
+                                                      xtensa_opcode opc, int u);
 
 
 
diff --git a/target/xtensa/xtensa-isa-internal.h b/target/xtensa/xtensa-isa-internal.h
index 40dd8bac96ee..b05be7f8cf9e 100644
--- a/target/xtensa/xtensa-isa-internal.h
+++ b/target/xtensa/xtensa-isa-internal.h
@@ -66,7 +66,7 @@ typedef struct xtensa_format_internal_struct {
     int length;                 /* Instruction length in bytes. */
     xtensa_format_encode_fn encode_fn;
     int num_slots;
-    int *slot_id;               /* Array[num_slots] of slot IDs. */
+    const int *slot_id;         /* Array[num_slots] of slot IDs. */
 } xtensa_format_internal;
 
 typedef struct xtensa_slot_internal_struct {
@@ -75,8 +75,8 @@ typedef struct xtensa_slot_internal_struct {
     int position;
     xtensa_get_slot_fn get_fn;
     xtensa_set_slot_fn set_fn;
-    xtensa_get_field_fn *get_field_fns; /* Array[field_id]. */
-    xtensa_set_field_fn *set_field_fns; /* Array[field_id]. */
+    const xtensa_get_field_fn *get_field_fns; /* Array[field_id]. */
+    const xtensa_set_field_fn *set_field_fns; /* Array[field_id]. */
     xtensa_opcode_decode_fn opcode_decode_fn;
     const char *nop_name;
 } xtensa_slot_internal;
@@ -103,22 +103,22 @@ typedef struct xtensa_arg_internal_struct {
 
 typedef struct xtensa_iclass_internal_struct {
     int num_operands;           /* Size of "operands" array. */
-    xtensa_arg_internal *operands;          /* Array[num_operands]. */
+    const xtensa_arg_internal *operands;        /* Array[num_operands]. */
 
     int num_stateOperands;      /* Size of "stateOperands" array. */
-    xtensa_arg_internal *stateOperands;     /* Array[num_stateOperands]. */
+    const xtensa_arg_internal *stateOperands;   /* Array[num_stateOperands]. */
 
     int num_interfaceOperands;  /* Size of "interfaceOperands". */
-    xtensa_interface *interfaceOperands;    /* Array[num_interfaceOperands]. */
+    const xtensa_interface *interfaceOperands;  /* Array[num_interfaceOperands]. */
 } xtensa_iclass_internal;
 
 typedef struct xtensa_opcode_internal_struct {
     const char *name;           /* Opcode mnemonic. */
     int iclass_id;              /* Iclass for this opcode. */
     uint32_t flags;             /* See XTENSA_OPCODE_* flags. */
-    xtensa_opcode_encode_fn *encode_fns;    /* Array[slot_id]. */
+    const xtensa_opcode_encode_fn *encode_fns;  /* Array[slot_id]. */
     int num_funcUnit_uses;      /* Number of funcUnit_use entries. */
-    xtensa_funcUnit_use *funcUnit_uses;     /* Array[num_funcUnit_uses]. */
+    const xtensa_funcUnit_use *funcUnit_uses;   /* Array[num_funcUnit_uses]. */
 } xtensa_opcode_internal;
 
 typedef struct xtensa_regfile_internal_struct {
@@ -171,34 +171,34 @@ typedef struct xtensa_isa_internal_struct {
     int insnbuf_size;           /* Number of insnbuf_words. */
 
     int num_formats;
-    xtensa_format_internal *formats;
+    const xtensa_format_internal *formats;
     xtensa_format_decode_fn format_decode_fn;
     xtensa_length_decode_fn length_decode_fn;
 
     int num_slots;
-    xtensa_slot_internal *slots;
+    const xtensa_slot_internal *slots;
 
     int num_fields;
 
     int num_operands;
-    xtensa_operand_internal *operands;
+    const xtensa_operand_internal *operands;
 
     int num_iclasses;
-    xtensa_iclass_internal *iclasses;
+    const xtensa_iclass_internal *iclasses;
 
     int num_opcodes;
-    xtensa_opcode_internal *opcodes;
+    const xtensa_opcode_internal *opcodes;
     xtensa_lookup_entry *opname_lookup_table;
 
     int num_regfiles;
-    xtensa_regfile_internal *regfiles;
+    const xtensa_regfile_internal *regfiles;
 
     int num_states;
-    xtensa_state_internal *states;
+    const xtensa_state_internal *states;
     xtensa_lookup_entry *state_lookup_table;
 
     int num_sysregs;
-    xtensa_sysreg_internal *sysregs;
+    const xtensa_sysreg_internal *sysregs;
     xtensa_lookup_entry *sysreg_lookup_table;
 
     /*
@@ -213,11 +213,11 @@ typedef struct xtensa_isa_internal_struct {
     xtensa_sysreg *sysreg_table[2];
 
     int num_interfaces;
-    xtensa_interface_internal *interfaces;
+    const xtensa_interface_internal *interfaces;
     xtensa_lookup_entry *interface_lookup_table;
 
     int num_funcUnits;
-    xtensa_funcUnit_internal *funcUnits;
+    const xtensa_funcUnit_internal *funcUnits;
     xtensa_lookup_entry *funcUnit_lookup_table;
 
     int num_stages;             /* Number of pipe stages. */
diff --git a/target/xtensa/xtensa-isa.c b/target/xtensa/xtensa-isa.c
index c564af340fa9..2f5d21f05815 100644
--- a/target/xtensa/xtensa-isa.c
+++ b/target/xtensa/xtensa-isa.c
@@ -280,7 +280,7 @@ xtensa_isa xtensa_isa_init(void *xtensa_modules, xtensa_isa_status *errno_p,
         }
     }
     for (n = 0; n < isa->num_sysregs; n++) {
-        xtensa_sysreg_internal *sreg = &isa->sysregs[n];
+        const xtensa_sysreg_internal *sreg = &isa->sysregs[n];
         is_user = sreg->is_user;
 
         if (sreg->number >= 0) {
@@ -391,7 +391,7 @@ int xtensa_isa_length_from_chars(xtensa_isa isa, const unsigned char *cp)
 int xtensa_isa_num_pipe_stages(xtensa_isa isa)
 {
     xtensa_opcode opcode;
-    xtensa_funcUnit_use *use;
+    const xtensa_funcUnit_use *use;
     int num_opcodes, num_uses;
     int i, stage, max_stage;
     xtensa_isa_internal *intisa = (xtensa_isa_internal *)isa;
@@ -801,8 +801,8 @@ int xtensa_opcode_num_funcUnit_uses(xtensa_isa isa, xtensa_opcode opc)
 }
 
 
-xtensa_funcUnit_use *xtensa_opcode_funcUnit_use(xtensa_isa isa,
-                                                xtensa_opcode opc, int u)
+const xtensa_funcUnit_use *xtensa_opcode_funcUnit_use(xtensa_isa isa,
+                                                      xtensa_opcode opc, int u)
 {
     xtensa_isa_internal *intisa = (xtensa_isa_internal *)isa;
 
@@ -833,10 +833,10 @@ xtensa_funcUnit_use *xtensa_opcode_funcUnit_use(xtensa_isa isa,
     } while (0)
 
 
-static xtensa_operand_internal *get_operand(xtensa_isa_internal *intisa,
-                                            xtensa_opcode opc, int opnd)
+static const xtensa_operand_internal *get_operand(xtensa_isa_internal *intisa,
+                                                  xtensa_opcode opc, int opnd)
 {
-    xtensa_iclass_internal *iclass;
+    const xtensa_iclass_internal *iclass;
     int iclass_id, operand_id;
 
     CHECK_OPCODE(intisa, opc, NULL);
@@ -851,7 +851,7 @@ static xtensa_operand_internal *get_operand(xtensa_isa_internal *intisa,
 const char *xtensa_operand_name(xtensa_isa isa, xtensa_opcode opc, int opnd)
 {
     xtensa_isa_internal *intisa = (xtensa_isa_internal *)isa;
-    xtensa_operand_internal *intop;
+    const xtensa_operand_internal *intop;
 
     intop = get_operand(intisa, opc, opnd);
     if (!intop) {
@@ -864,9 +864,9 @@ const char *xtensa_operand_name(xtensa_isa isa, xtensa_opcode opc, int opnd)
 int xtensa_operand_is_visible(xtensa_isa isa, xtensa_opcode opc, int opnd)
 {
     xtensa_isa_internal *intisa = (xtensa_isa_internal *)isa;
-    xtensa_iclass_internal *iclass;
+    const xtensa_iclass_internal *iclass;
     int iclass_id, operand_id;
-    xtensa_operand_internal *intop;
+    const xtensa_operand_internal *intop;
 
     CHECK_OPCODE(intisa, opc, XTENSA_UNDEFINED);
     iclass_id = intisa->opcodes[opc].iclass_id;
@@ -891,7 +891,7 @@ int xtensa_operand_is_visible(xtensa_isa isa, xtensa_opcode opc, int opnd)
 char xtensa_operand_inout(xtensa_isa isa, xtensa_opcode opc, int opnd)
 {
     xtensa_isa_internal *intisa = (xtensa_isa_internal *)isa;
-    xtensa_iclass_internal *iclass;
+    const xtensa_iclass_internal *iclass;
     int iclass_id;
     char inout;
 
@@ -917,7 +917,7 @@ int xtensa_operand_get_field(xtensa_isa isa, xtensa_opcode opc, int opnd,
                              const xtensa_insnbuf slotbuf, uint32_t *valp)
 {
     xtensa_isa_internal *intisa = (xtensa_isa_internal *)isa;
-    xtensa_operand_internal *intop;
+    const xtensa_operand_internal *intop;
     int slot_id;
     xtensa_get_field_fn get_fn;
 
@@ -953,7 +953,7 @@ int xtensa_operand_set_field(xtensa_isa isa, xtensa_opcode opc, int opnd,
                              xtensa_insnbuf slotbuf, uint32_t val)
 {
     xtensa_isa_internal *intisa = (xtensa_isa_internal *)isa;
-    xtensa_operand_internal *intop;
+    const xtensa_operand_internal *intop;
     int slot_id;
     xtensa_set_field_fn set_fn;
 
@@ -988,7 +988,7 @@ int xtensa_operand_encode(xtensa_isa isa, xtensa_opcode opc, int opnd,
                           uint32_t *valp)
 {
     xtensa_isa_internal *intisa = (xtensa_isa_internal *)isa;
-    xtensa_operand_internal *intop;
+    const xtensa_operand_internal *intop;
     uint32_t test_val, orig_val;
 
     intop = get_operand(intisa, opc, opnd);
@@ -1062,7 +1062,7 @@ int xtensa_operand_decode(xtensa_isa isa, xtensa_opcode opc, int opnd,
                           uint32_t *valp)
 {
     xtensa_isa_internal *intisa = (xtensa_isa_internal *)isa;
-    xtensa_operand_internal *intop;
+    const xtensa_operand_internal *intop;
 
     intop = get_operand(intisa, opc, opnd);
     if (!intop) {
@@ -1086,7 +1086,7 @@ int xtensa_operand_decode(xtensa_isa isa, xtensa_opcode opc, int opnd,
 int xtensa_operand_is_register(xtensa_isa isa, xtensa_opcode opc, int opnd)
 {
     xtensa_isa_internal *intisa = (xtensa_isa_internal *)isa;
-    xtensa_operand_internal *intop;
+    const xtensa_operand_internal *intop;
 
     intop = get_operand(intisa, opc, opnd);
     if (!intop) {
@@ -1104,7 +1104,7 @@ xtensa_regfile xtensa_operand_regfile(xtensa_isa isa, xtensa_opcode opc,
                                       int opnd)
 {
     xtensa_isa_internal *intisa = (xtensa_isa_internal *)isa;
-    xtensa_operand_internal *intop;
+    const xtensa_operand_internal *intop;
 
     intop = get_operand(intisa, opc, opnd);
     if (!intop) {
@@ -1118,7 +1118,7 @@ xtensa_regfile xtensa_operand_regfile(xtensa_isa isa, xtensa_opcode opc,
 int xtensa_operand_num_regs(xtensa_isa isa, xtensa_opcode opc, int opnd)
 {
     xtensa_isa_internal *intisa = (xtensa_isa_internal *)isa;
-    xtensa_operand_internal *intop;
+    const xtensa_operand_internal *intop;
 
     intop = get_operand(intisa, opc, opnd);
     if (!intop) {
@@ -1132,7 +1132,7 @@ int xtensa_operand_num_regs(xtensa_isa isa, xtensa_opcode opc, int opnd)
 int xtensa_operand_is_known_reg(xtensa_isa isa, xtensa_opcode opc, int opnd)
 {
     xtensa_isa_internal *intisa = (xtensa_isa_internal *)isa;
-    xtensa_operand_internal *intop;
+    const xtensa_operand_internal *intop;
 
     intop = get_operand(intisa, opc, opnd);
     if (!intop) {
@@ -1149,7 +1149,7 @@ int xtensa_operand_is_known_reg(xtensa_isa isa, xtensa_opcode opc, int opnd)
 int xtensa_operand_is_PCrelative(xtensa_isa isa, xtensa_opcode opc, int opnd)
 {
     xtensa_isa_internal *intisa = (xtensa_isa_internal *)isa;
-    xtensa_operand_internal *intop;
+    const xtensa_operand_internal *intop;
 
     intop = get_operand(intisa, opc, opnd);
     if (!intop) {
@@ -1167,7 +1167,7 @@ int xtensa_operand_do_reloc(xtensa_isa isa, xtensa_opcode opc, int opnd,
                             uint32_t *valp, uint32_t pc)
 {
     xtensa_isa_internal *intisa = (xtensa_isa_internal *)isa;
-    xtensa_operand_internal *intop;
+    const xtensa_operand_internal *intop;
 
     intop = get_operand(intisa, opc, opnd);
     if (!intop) {
@@ -1199,7 +1199,7 @@ int xtensa_operand_undo_reloc(xtensa_isa isa, xtensa_opcode opc, int opnd,
                               uint32_t *valp, uint32_t pc)
 {
     xtensa_isa_internal *intisa = (xtensa_isa_internal *)isa;
-    xtensa_operand_internal *intop;
+    const xtensa_operand_internal *intop;
 
     intop = get_operand(intisa, opc, opnd);
     if (!intop) {
@@ -1247,7 +1247,7 @@ xtensa_state xtensa_stateOperand_state(xtensa_isa isa, xtensa_opcode opc,
                                        int stOp)
 {
     xtensa_isa_internal *intisa = (xtensa_isa_internal *)isa;
-    xtensa_iclass_internal *iclass;
+    const xtensa_iclass_internal *iclass;
     int iclass_id;
 
     CHECK_OPCODE(intisa, opc, XTENSA_UNDEFINED);
@@ -1261,7 +1261,7 @@ xtensa_state xtensa_stateOperand_state(xtensa_isa isa, xtensa_opcode opc,
 char xtensa_stateOperand_inout(xtensa_isa isa, xtensa_opcode opc, int stOp)
 {
     xtensa_isa_internal *intisa = (xtensa_isa_internal *)isa;
-    xtensa_iclass_internal *iclass;
+    const xtensa_iclass_internal *iclass;
     int iclass_id;
 
     CHECK_OPCODE(intisa, opc, 0);
@@ -1294,7 +1294,7 @@ xtensa_interface xtensa_interfaceOperand_interface(xtensa_isa isa,
                                                    int ifOp)
 {
     xtensa_isa_internal *intisa = (xtensa_isa_internal *)isa;
-    xtensa_iclass_internal *iclass;
+    const xtensa_iclass_internal *iclass;
     int iclass_id;
 
     CHECK_OPCODE(intisa, opc, XTENSA_UNDEFINED);
-- 
2.55.0




