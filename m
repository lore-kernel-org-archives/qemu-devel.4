Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 085B3606A695
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:29:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=brhPlsp2;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rev.ng header.i=@rev.ng header.a=rsa-sha256 header.s=dkim header.b=TZg325aB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=jQyawfRKpiWX2EyeWOqiw+88FC1N4LjOPIX9eoRfsBQ=; b=brhPlsp2lvMUWSNoDIohjF
	J//fF9GwrHI4EewwZBReWCQITzrYqS94EmV7FMO6/ZBCjOQtNFrInqcQX3ApbmW5Lf3UtspVYhB7u
	CWvSniJ6bnCH8IoSAIXrzgzeF+OuCWlTUwSyqS2TAbYt+PQHlwHyz+9X1UO4RZ1mRyAuAuYG0Lmpe
	4kf5lRwBh7GioVThsmA/64NsdfMznURAnjtGUctkbIXYgZw0tWM3Rjz1+7tvrE/QHsoBZVfgbOkIA
	5Lj5TwYST0wRXypChxpKok+soLkN40tNhJZqojYxuWT/R6ebE82ZiodfzLcja0K0SjYRdakOtSFax
	iwMSYwEyeqJA==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xibuf-0004OR-7u; Tue, 29 Dec 2026 13:27:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibud-0004NM-Bo
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:27:07 -0500
Received: from rev.ng ([94.130.142.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibuZ-0006Fo-Pk
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:27:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rev.ng;
 s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
 Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive:List-Unsubscribe:List-Unsubscribe-Post:
 List-Help; bh=jQyawfRKpiWX2EyeWOqiw+88FC1N4LjOPIX9eoRfsBQ=; b=TZg325aBPbNBgmG
 5i1rA8Zjj1BABSfnRp9/PIUpFwVXu473C9gYwxzsG+VrhL61iUm2KHmsXv2E7cP6Ss+dvFFUurrCI
 11e6fJvdMhUaUXV7fXKN6VBbOG4i9J6BwYtOJnEHtdAw6nnjl3O6vEQuvt7aV6gPwSZ5pcyylHm0C
 gg=;
To: qemu-devel@nongnu.org
Cc: ale@rev.ng, dev@anjo.sh, brian.cain@oss.qualcomm.com,
 philmd@oss.qualcomm.com, pierrick.bouvier@oss.qualcomm.com,
 richard.henderson@linaro.org, Anton Johansson <anjo@rev.ng>
Subject: [PATCH v3 06/56] helper-to-tcg: Introduce get-llvm-ir.py
Date: Tue, 29 Dec 2026 19:32:21 +0100
Message-ID: <20261229183312.27880-7-anjo@rev.ng>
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

Introduces a new python helper script to convert a set of QEMU .c files to
LLVM IR .ll using clang.  Compile flags are found by looking at
compile_commands.json, and llvm-link is used to link together all LLVM
modules into a single module.

Reviewed-by: Alessandro Di Federico <ale@rev.ng>
Signed-off-by: Anton Johansson <anjo@rev.ng>
---
 subprojects/helper-to-tcg/get-llvm-ir.py | 164 +++++++++++++++++++++++
 subprojects/helper-to-tcg/meson.build    |   8 ++
 2 files changed, 172 insertions(+)
 create mode 100755 subprojects/helper-to-tcg/get-llvm-ir.py

diff --git a/subprojects/helper-to-tcg/get-llvm-ir.py b/subprojects/helper-to-tcg/get-llvm-ir.py
new file mode 100755
index 0000000000..e542ddbea4
--- /dev/null
+++ b/subprojects/helper-to-tcg/get-llvm-ir.py
@@ -0,0 +1,164 @@
+#!/usr/bin/env python3
+
+##
+##  Copyright(c) 2026 rev.ng Labs Srl. All Rights Reserved.
+##
+##  This program is free software; you can redistribute it and/or modify
+##  it under the terms of the GNU General Public License as published by
+##  the Free Software Foundation; either version 2 of the License, or
+##  (at your option) any later version.
+##
+##  This program is distributed in the hope that it will be useful,
+##  but WITHOUT ANY WARRANTY; without even the implied warranty of
+##  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+##  GNU General Public License for more details.
+##
+##  You should have received a copy of the GNU General Public License
+##  along with this program; if not, see <http://www.gnu.org/licenses/>.
+##
+
+import argparse
+import json
+import os
+import shlex
+import sys
+import subprocess
+
+
+def run_command(command):
+    proc = subprocess.Popen(command, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
+    out = proc.communicate()
+    if proc.wait() != 0:
+        sys.exit(f"Command: {' '.join(command)} exited with {proc.returncode}\n"
+                 f"output:\n{out}\n")
+
+
+def find_compile_commands(compile_commands_path, clang_path, input_path, target):
+    with open(compile_commands_path, "r") as f:
+        compile_commands = json.load(f)
+        for compile_command in compile_commands:
+            path = compile_command["file"]
+            if os.path.basename(path) != os.path.basename(input_path):
+                continue
+
+            os.chdir(compile_command["directory"])
+            command = compile_command["command"]
+
+            # If building multiple targets there's a chance
+            # input files share the same path and name.
+            # This could cause us to find the wrong compile
+            # command, we use the target path to distinguish
+            # between these.
+            if not target in command:
+                continue
+
+            argv = shlex.split(command)
+            argv[0] = clang_path
+
+            return argv
+
+    raise ValueError(f"Unable to find compile command for {input_path}")
+
+
+def generate_llvm_ir(
+    compile_commands_path, clang_path, output_path, input_path, target,
+    depfile_path, depfile_target
+):
+    command = find_compile_commands(
+        compile_commands_path, clang_path, input_path, target
+    )
+
+    flags_to_remove = {
+        # Added by QEMU as a hardening flag, initializes all stack
+        # variables to 0, makes sense in C but not TCG where it would
+        # result in excessive zeroing.
+        "-ftrivial-auto-var-init=zero",
+        # Added by QEMU for GCC, not supported by clang.
+        "-fzero-init-padding-bits=all",
+    }
+
+    # Remove
+    #   - Generation of makefile rules (-MD, and -MQ,-MF target);
+    #   - Output of object files (-o target);
+    #   - Excessive zero-initialization of block-scope variables
+    #     (-ftrivial-auto-var-init=zero);
+    #   - Flags only supported by GCC (-fzero-init-padding-bits=all);
+    #   - And any optimization flags (-O).
+    for i, arg in reversed(list(enumerate(command))):
+        if arg in {"-MQ", "-o", "-MF"}:
+            del command[i : i + 2]
+        elif arg.startswith("-O") or arg == "-MD" or arg in flags_to_remove:
+            del command[i]
+
+    # Emit makefile rules with the final output as target, so the rules
+    # for all inputs can be concatenated into a single depfile.
+    if depfile_path:
+        command += ["-MD", "-MF", depfile_path, "-MT", depfile_target]
+
+    # Define a HELPER_TO_TCG macro for translation units wanting to
+    # conditionally include or exclude code during translation to TCG.
+    # Disable optimization (-O0) and make sure clang doesn't emit optnone
+    # attributes (-disable-O0-optnone) which inhibit further optimization.
+    # Optimization will be performed at a later stage in the helper-to-tcg
+    # pipeline.  Disable unknown warning options (to clang) which might be
+    # added when compiling with GCC.
+    command += [
+        "-Wno-unknown-warning-option",
+        "-c",
+        "-emit-llvm",
+        "-DHELPER_TO_TCG_IR_GEN",
+        "-O0",
+        "-g",
+        "-Xclang",
+        "-disable-O0-optnone",
+    ]
+    if output_path:
+        command += ["-o", output_path]
+
+    run_command(command)
+
+
+def main():
+    parser = argparse.ArgumentParser(
+        description="Produce the LLVM IR of a given .c file."
+    )
+    parser.add_argument(
+        "--compile-commands", required=True, help="Path to compile_commands.json"
+    )
+    parser.add_argument("--clang", default="clang", help="Path to clang.")
+    parser.add_argument("--llvm-link", default="llvm-link", help="Path to llvm-link.")
+    parser.add_argument("-o", "--output", required=True, help="Output .bc file path")
+    parser.add_argument(
+        "--depfile", help="Output makefile rules listing dependencies of --output"
+    )
+    parser.add_argument(
+        "--target-path", help="Path to QEMU target dir. (e.q. target/i386)"
+    )
+    parser.add_argument("inputs", nargs="+", help=".c file inputs")
+    args = parser.parse_args()
+
+    outputs = []
+    depfiles = []
+    for input in args.inputs:
+        output = os.path.basename(input) + ".bc"
+        depfile = output + ".d" if args.depfile else None
+        generate_llvm_ir(
+            args.compile_commands, args.clang, output, input, args.target_path,
+            depfile, args.output
+        )
+        outputs.append(output)
+        if depfile:
+            depfiles.append(depfile)
+
+    run_command([args.llvm_link] + outputs + ["-o", args.output])
+
+    # Concatenate all .d files.
+    if args.depfile:
+        with open(args.depfile, "w") as out:
+            for d in depfiles:
+                with open(d, "r") as f:
+                    out.write(f.read())
+
+
+if __name__ == "__main__":
+    sys.exit(main())
diff --git a/subprojects/helper-to-tcg/meson.build b/subprojects/helper-to-tcg/meson.build
index c7e2ab5dac..35045df7eb 100644
--- a/subprojects/helper-to-tcg/meson.build
+++ b/subprojects/helper-to-tcg/meson.build
@@ -40,6 +40,14 @@ endif
 sources = [
 ]
 
+clang = bindir / 'clang'
+llvm_link = bindir / 'llvm-link'
+
+get_llvm_ir_cmd = [python, meson.current_source_dir() / 'get-llvm-ir.py',
+                   '--compile-commands', 'compile_commands.json',
+                   '--clang', clang,
+                   '--llvm-link', llvm_link]
+
 pipeline = executable('helper-to-tcg', sources,
                       include_directories: ['include'] + [incdir],
                       link_args: [ldflags] + [libs] + [syslibs],
-- 
2.52.0


