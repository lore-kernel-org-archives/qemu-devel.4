Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F03606A335
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:56:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=K4b6jRZa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiVll-00017G-Ji; Tue, 29 Dec 2026 06:53:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVlj-00016r-Q7
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:53:31 -0500
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVlh-0003Lf-RF
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:53:31 -0500
Received: by mail-dy1-x132c.google.com with SMTP id
 5a478bee46e88-38d387cb0a3so2437455eec.1
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 03:53:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798545208; x=1799150008; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+Sm7NvAcEGxyT/eqWA4hqY2BxYdmYuY+43R4iU7Sfto=;
 b=K4b6jRZaFSggIl1tFEfHUZ4DLPUAYuqiagGxmOUS8Rj6/xPqKMGmguvO+Fm+E6Gfll
 ClOZ2PRFHfIfSpBSaRLAptksDGv6zswwXrtVGhjzeVkUfZ/jlmo6c5uf066pTjKqdrcF
 JYDScs61PtsKQN4YQ4ywLRy5VtJUmkPQIR7lx6W0pRGWqacbiifVKoYG9bxwk4YDt2CO
 fmf3ZpZCtK4UDrbdrUdfYfolHFUhySiZLy2GT7QEgoRs7JlNwqDlzhQzpeCN4NhJ8sZi
 cVIggZyp9W8itwaAxKlso3n8/6VOwS6/UuXX6uje7mfBRoyH23RVYr0MgF7tCjJKCUw1
 jqPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798545208; x=1799150008;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+Sm7NvAcEGxyT/eqWA4hqY2BxYdmYuY+43R4iU7Sfto=;
 b=Nrijg0pSdp1ok7YROSS1xMwkC749JE/0jPeC6DIEHKwhZoBJwBgd92sv8rGfVW3j7y
 OszieqmUq72XGXcLUIWF88UY0mJ8eiDiWRRlZl+L++gUJSG3yD6csQrSFdNtv4YJFc4D
 bbhA5br27BeToAIXdGdc91lOmqWgE3htWyXpfjQOTCvfbdQPJM/VHQvGVNYQGoxtwy4I
 Mzgh8i43r91o63yLgWlsIzpKA60PAFMscLl3ofQCMgNPUzbuaBlfaFMCxWtGQnhLhWij
 NXgbBlPBUwxTWQxD5V+3540FUnnSqmpnQ0qxPY7Ae4KtNX6UPo/zFH9ozHxwERl0fQVd
 INYQ==
X-Gm-Message-State: AB4q+uFCwOvHVjLaewiccNzSaOuML5UBUTxzU8KEQtmG9oCzP6SHJf14
 z2otwvbyNJ0kF8OtmNYWQxhY26De5h/YA4VbmMWF8kVPdOL6f+ONMuHq87CcN/CR1kKrPccY2OX
 5N5/moqI=
X-Gm-Gg: AZFdTZcnuv4iLg+I5ESX7pQZoEz4/tOv3CNdXgvQI45dk5IPymaAuuU6a/UkhlM0jj9
 0ru1dF8KrxykH2D3S06oWXptxk7LOjFzyVL91+a3XGDD/GLmaTQDcBkOCVuXET0fJfWTz+9T8Hw
 JtSkwSmdFSA6MrazLI0hC5CySd3OIX8Xdw/Axlm2hxLIucNG8E7CmCUX3qSPp+chbJBYfwHY3d1
 aLY9oed5J6bdyn5ua9IvxGWf05s7mkuvDPZDf8c2c+ZlsvRKE90+RjuCNBz8vrLTmJ/p3t6zeJp
 4L9Cmb0xLFnIZmrfrhcwgIYrzXsyPhc1WcGa+xqu1jsWCE9X3x22G5Qcr+VBdSmcbCo7ZOMn+Fb
 mawpm3+9/MGBsf30YTXjLVOvBQLfYWDSsudze636JTSRFRcHVv8XyVWAR6UEY5w3BAbKttoNmZE
 sq+HpmOnzOa9oareLDz7CMp5uqVRnBjH8LDQeBQXSNIEA6jMBn9W/GgFeTxnXdS0iYmo5LId0Us
 Edwkpt72BJ0zRzQ5kNxECgdWkjUe/Aa0a5p0ycLTzyVncaE6MiEy0ui6BwfDFNqCRKdzpzMoafw
 7hIvNO6j5goUxTXRhg5oGXHzmodDOFZNu0Bkjh6MB2O2+zeecpBd
X-Received: by 2002:a05:7300:d51a:b0:385:5ea7:73f with SMTP id
 5a478bee46e88-38b278dc714mr37520067eec.7.1798545208248; 
 Tue, 29 Dec 2026 03:53:28 -0800 (PST)
Received: from stoup ([43.252.115.83]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d38c24c0asm35541513eec.18.2026.12.29.03.53.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 03:53:27 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: WX Chen <wxchen0913@gmail.com>
Subject: [PULL 03/36] tcg: move gvec min/max opcode lists to file scope
Date: Tue, 29 Dec 2026 22:52:40 +1100
Message-ID: <20261229115314.2458236-5-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229115314.2458236-1-richard.henderson@linaro.org>
References: <20261229115314.2458236-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132c;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

From: WX Chen <wxchen0913@gmail.com>

Move the opcode lists for vector-vector min/max operations to file
scope for reuse by the vector-scalar forms.

AI-used-for: code
Signed-off-by: WX Chen <wxchen0913@gmail.com>
Reviewed-by: Richard Henderson <richard.henderson@linaro.org>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <20261225-feat-vmin-vmax-gvec-v1-1-55a147ed3dd2@gmail.com>
---
 tcg/tcg-op-gvec.c | 44 ++++++++++++++++++++++++--------------------
 1 file changed, 24 insertions(+), 20 deletions(-)

diff --git a/tcg/tcg-op-gvec.c b/tcg/tcg-op-gvec.c
index 72abb0a08e..51f92d1007 100644
--- a/tcg/tcg-op-gvec.c
+++ b/tcg/tcg-op-gvec.c
@@ -2488,30 +2488,31 @@ void tcg_gen_gvec_ussub(unsigned vece, uint32_t dofs, uint32_t aofs,
                           tcg_env, bofs, oprsz, maxsz);
 }
 
+static const TCGOpcode vecop_list_smin[] = { INDEX_op_smin_vec, 0 };
+
 void tcg_gen_gvec_smin_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
                            TCGv_ptr abase, uint32_t aofs,
                            TCGv_ptr bbase, uint32_t bofs,
                            uint32_t oprsz, uint32_t maxsz)
 {
-    static const TCGOpcode vecop_list[] = { INDEX_op_smin_vec, 0 };
     static const GVecGen3 g[4] = {
         { .fniv = tcg_gen_smin_vec,
           .fno = gen_helper_gvec_smin8,
-          .opt_opc = vecop_list,
+          .opt_opc = vecop_list_smin,
           .vece = MO_8 },
         { .fniv = tcg_gen_smin_vec,
           .fno = gen_helper_gvec_smin16,
-          .opt_opc = vecop_list,
+          .opt_opc = vecop_list_smin,
           .vece = MO_16 },
         { .fni4 = tcg_gen_smin_i32,
           .fniv = tcg_gen_smin_vec,
           .fno = gen_helper_gvec_smin32,
-          .opt_opc = vecop_list,
+          .opt_opc = vecop_list_smin,
           .vece = MO_32 },
         { .fni8 = tcg_gen_smin_i64,
           .fniv = tcg_gen_smin_vec,
           .fno = gen_helper_gvec_smin64,
-          .opt_opc = vecop_list,
+          .opt_opc = vecop_list_smin,
           .vece = MO_64 }
     };
     tcg_debug_assert(vece <= MO_64);
@@ -2526,30 +2527,31 @@ void tcg_gen_gvec_smin(unsigned vece, uint32_t dofs, uint32_t aofs,
                           tcg_env, bofs, oprsz, maxsz);
 }
 
+static const TCGOpcode vecop_list_umin[] = { INDEX_op_umin_vec, 0 };
+
 void tcg_gen_gvec_umin_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
                            TCGv_ptr abase, uint32_t aofs,
                            TCGv_ptr bbase, uint32_t bofs,
                            uint32_t oprsz, uint32_t maxsz)
 {
-    static const TCGOpcode vecop_list[] = { INDEX_op_umin_vec, 0 };
     static const GVecGen3 g[4] = {
         { .fniv = tcg_gen_umin_vec,
           .fno = gen_helper_gvec_umin8,
-          .opt_opc = vecop_list,
+          .opt_opc = vecop_list_umin,
           .vece = MO_8 },
         { .fniv = tcg_gen_umin_vec,
           .fno = gen_helper_gvec_umin16,
-          .opt_opc = vecop_list,
+          .opt_opc = vecop_list_umin,
           .vece = MO_16 },
         { .fni4 = tcg_gen_umin_i32,
           .fniv = tcg_gen_umin_vec,
           .fno = gen_helper_gvec_umin32,
-          .opt_opc = vecop_list,
+          .opt_opc = vecop_list_umin,
           .vece = MO_32 },
         { .fni8 = tcg_gen_umin_i64,
           .fniv = tcg_gen_umin_vec,
           .fno = gen_helper_gvec_umin64,
-          .opt_opc = vecop_list,
+          .opt_opc = vecop_list_umin,
           .vece = MO_64 }
     };
     tcg_debug_assert(vece <= MO_64);
@@ -2564,30 +2566,31 @@ void tcg_gen_gvec_umin(unsigned vece, uint32_t dofs, uint32_t aofs,
                           tcg_env, bofs, oprsz, maxsz);
 }
 
+static const TCGOpcode vecop_list_smax[] = { INDEX_op_smax_vec, 0 };
+
 void tcg_gen_gvec_smax_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
                            TCGv_ptr abase, uint32_t aofs,
                            TCGv_ptr bbase, uint32_t bofs,
                            uint32_t oprsz, uint32_t maxsz)
 {
-    static const TCGOpcode vecop_list[] = { INDEX_op_smax_vec, 0 };
     static const GVecGen3 g[4] = {
         { .fniv = tcg_gen_smax_vec,
           .fno = gen_helper_gvec_smax8,
-          .opt_opc = vecop_list,
+          .opt_opc = vecop_list_smax,
           .vece = MO_8 },
         { .fniv = tcg_gen_smax_vec,
           .fno = gen_helper_gvec_smax16,
-          .opt_opc = vecop_list,
+          .opt_opc = vecop_list_smax,
           .vece = MO_16 },
         { .fni4 = tcg_gen_smax_i32,
           .fniv = tcg_gen_smax_vec,
           .fno = gen_helper_gvec_smax32,
-          .opt_opc = vecop_list,
+          .opt_opc = vecop_list_smax,
           .vece = MO_32 },
         { .fni8 = tcg_gen_smax_i64,
           .fniv = tcg_gen_smax_vec,
           .fno = gen_helper_gvec_smax64,
-          .opt_opc = vecop_list,
+          .opt_opc = vecop_list_smax,
           .vece = MO_64 }
     };
     tcg_debug_assert(vece <= MO_64);
@@ -2602,30 +2605,31 @@ void tcg_gen_gvec_smax(unsigned vece, uint32_t dofs, uint32_t aofs,
                           tcg_env, bofs, oprsz, maxsz);
 }
 
+static const TCGOpcode vecop_list_umax[] = { INDEX_op_umax_vec, 0 };
+
 void tcg_gen_gvec_umax_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
                            TCGv_ptr abase, uint32_t aofs,
                            TCGv_ptr bbase, uint32_t bofs,
                            uint32_t oprsz, uint32_t maxsz)
 {
-    static const TCGOpcode vecop_list[] = { INDEX_op_umax_vec, 0 };
     static const GVecGen3 g[4] = {
         { .fniv = tcg_gen_umax_vec,
           .fno = gen_helper_gvec_umax8,
-          .opt_opc = vecop_list,
+          .opt_opc = vecop_list_umax,
           .vece = MO_8 },
         { .fniv = tcg_gen_umax_vec,
           .fno = gen_helper_gvec_umax16,
-          .opt_opc = vecop_list,
+          .opt_opc = vecop_list_umax,
           .vece = MO_16 },
         { .fni4 = tcg_gen_umax_i32,
           .fniv = tcg_gen_umax_vec,
           .fno = gen_helper_gvec_umax32,
-          .opt_opc = vecop_list,
+          .opt_opc = vecop_list_umax,
           .vece = MO_32 },
         { .fni8 = tcg_gen_umax_i64,
           .fniv = tcg_gen_umax_vec,
           .fno = gen_helper_gvec_umax64,
-          .opt_opc = vecop_list,
+          .opt_opc = vecop_list_umax,
           .vece = MO_64 }
     };
     tcg_debug_assert(vece <= MO_64);
-- 
2.53.0


