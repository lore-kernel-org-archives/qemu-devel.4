Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F0F6606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:35:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=bLvDLybj;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rev.ng header.i=@rev.ng header.a=rsa-sha256 header.s=dkim header.b=A5vqDpdg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=i8wVSd8xqROaxvCm/+XH8Y7VGqXj4CCoE3d1xweVZ9c=; b=bLvDLybjLYIajtEFVSU3Th
	eJtaX1WsDXX9Upnp8HFS0+DBRDTAZz/A9iskjf/iCTzzuMfZ4VTyb1k6NUVrPDHDDYY9d2TdksxnZ
	n36GfxyKKEstB2WvrQU2o3/Nywr2ksBAMz7x3+VQXDhaqO+Us3EfPcsQn58r8995ln9HJhzoQc8G6
	nN4/dWYn1gjbyOQFUicqvHSIwDxSyJjDtyfeWxLCPLsd/KWy5P5cj0PsB9cncyNf5Ng78WfgQOTYi
	CwDevH8no8W+xI6HV0UV8/lYu9oyA4p/mkmgw8aBFaVx/s1ziSs7/t+4o6f8OeBJQ2qqpl3r+7xnE
	6oZc/7y0Ft+A==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xibxK-0007uC-Us; Tue, 29 Dec 2026 13:29:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibw0-0005OF-8Z
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:28:33 -0500
Received: from rev.ng ([94.130.142.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibvx-0005iB-Ij
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:28:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rev.ng;
 s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
 Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive:List-Unsubscribe:List-Unsubscribe-Post:
 List-Help; bh=i8wVSd8xqROaxvCm/+XH8Y7VGqXj4CCoE3d1xweVZ9c=; b=A5vqDpdgdemNMef
 TeIAhP9SIEG8a8EijC0WthD4UpL9QXtql7U5tGKqtNRS0ytF4Jdb/wPJiNxHlk9rZs0RK6konFsSo
 pdOcx9aCxBRhCh1m+VsdA53wuRNdFbeJ55qnNrKbGuG+HZNuM1GUZx43JRuSCgNinNjnLAY9ez8Nf
 8k=;
To: qemu-devel@nongnu.org
Cc: ale@rev.ng, dev@anjo.sh, brian.cain@oss.qualcomm.com,
 philmd@oss.qualcomm.com, pierrick.bouvier@oss.qualcomm.com,
 richard.henderson@linaro.org, Anton Johansson <anjo@rev.ng>
Subject: [PATCH v3 54/56] target/hexagon: Use idef-parser as a fallback
Date: Tue, 29 Dec 2026 19:33:09 +0100
Message-ID: <20261229183312.27880-55-anjo@rev.ng>
In-Reply-To: <20261229183312.27880-1-anjo@rev.ng>
References: <20261229183312.27880-1-anjo@rev.ng>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=94.130.142.21; envelope-from=anjo@rev.ng;
 helo=rev.ng
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
Reply-to:  Anton Johansson <anjo@rev.ng>
From:  Anton Johansson via qemu development <qemu-devel@nongnu.org>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Only generate input functions to idef-parser for instructions which
failed to be translated by helper-to-tcg, and which have no overrides.

Signed-off-by: Anton Johansson <anjo@rev.ng>
---
 target/hexagon/gen_idef_parser_funcs.py |  3 +++
 target/hexagon/hex_common.py            | 16 ++++++++++++++++
 2 files changed, 19 insertions(+)

diff --git a/target/hexagon/gen_idef_parser_funcs.py b/target/hexagon/gen_idef_parser_funcs.py
index bc83e81236..ad0748abea 100644
--- a/target/hexagon/gen_idef_parser_funcs.py
+++ b/target/hexagon/gen_idef_parser_funcs.py
@@ -62,6 +62,9 @@ def main():
             ## Skip instructions with overrides
             if hex_common.skip_qemu_helper(tag):
                 continue
+            ## Skip instructions translated by helper-to-tcg
+            if hex_common.is_helper_to_tcg_enabled(tag):
+                continue
             ## Skip the priv instructions
             if "A_PRIV" in hex_common.attribdict[tag]:
                 continue
diff --git a/target/hexagon/hex_common.py b/target/hexagon/hex_common.py
index 2e6bd52748..6ad54598e7 100755
--- a/target/hexagon/hex_common.py
+++ b/target/hexagon/hex_common.py
@@ -34,6 +34,7 @@
 idef_parser_enabled = {}  # tags enabled for idef-parser
 helper_to_tcg_manual = {}  # tags enabled for helper-to-tcg,
                            # which need to be called manually
+helper_to_tcg_enabled = {}  # tags enabled for helper-to-tcg
 
 
 def is_sysemu_tag(tag):
@@ -689,6 +690,10 @@ def is_helper_to_tcg_manual(tag):
     return tag in helper_to_tcg_manual
 
 
+def is_helper_to_tcg_enabled(tag):
+    return tag in helper_to_tcg_enabled
+
+
 def is_hvx_insn(tag):
     return "A_CVI" in attribdict[tag]
 
@@ -738,6 +743,13 @@ def read_helper_to_tcg_manual_file(name):
         helper_to_tcg_manual = set(lines)
 
 
+def read_helper_to_tcg_enabled_file(name):
+    global helper_to_tcg_enabled
+    with open(name, "r") as helper_to_tcg_enabled_file:
+        lines = helper_to_tcg_enabled_file.read().strip().split("\n")
+        helper_to_tcg_enabled = set(lines)
+
+
 def is_predicated(tag):
     return "A_CONDEXEC" in attribdict[tag]
 
@@ -2286,6 +2298,8 @@ def parse_common_args(desc):
     parser.add_argument("--helper-to-tcg-manual",
                         help="file of instructions translated by helper-to-tcg"
                              ", which need to be called manually")
+    parser.add_argument("--helper-to-tcg-enabled",
+                        help="file of instructions translated by helper-to-tcg")
     args = parser.parse_args()
     read_semantics_file(args.semantics)
     read_overrides_file(args.overrides)
@@ -2296,6 +2310,8 @@ def parse_common_args(desc):
         read_idef_parser_enabled_file(args.idef_parser)
     if args.helper_to_tcg_manual:
         read_helper_to_tcg_manual_file(args.helper_to_tcg_manual)
+    if args.helper_to_tcg_enabled:
+        read_helper_to_tcg_enabled_file(args.helper_to_tcg_enabled)
     calculate_attribs()
     init_registers()
     return args
-- 
2.52.0


