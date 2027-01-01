Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 637E9606A686
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 15:03:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OVGjo2Yi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xje9s-00030o-Mz; Fri, 01 Jan 2027 10:03:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xje9l-0002ye-6m
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 10:03:04 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xje9i-0002Pe-IU
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 10:03:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798815776;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=DItnskrZkHBPz9Jyi2C68G8c6Yjr9x1TFY2O+PfYO8A=;
 b=OVGjo2YiC+bD7gsL3C8lZqMFYAAm61Sc1e7ufg8/tEKV/RKwg6FOy34nT+BblA8ZKLjh7y
 xgQa7OX8lQky7mGtMnH84zY/V9iJfOgjc6TRPETQTqXKltsSJxzuruyythuyXJhDKMYDjm
 K55INMb5xh1lkXKPY95wjG59xRQ/Kao=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-528-hqrs8YEKPG-C6g-jm2fVhw-1; Fri,
 1 Jan 2027 15:02:54 +0000
X-MC-Unique: hqrs8YEKPG-C6g-jm2fVhw-1
X-Mimecast-MFC-AGG-ID: hqrs8YEKPG-C6g-jm2fVhw_1798815773
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 2D0D6180034F; Fri,  1 Jan 2027 15:02:53 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id C47D418005BD; Fri,  1 Jan 2027 15:02:50 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: Quintin Kong <quintin.kong@foxmail.com>
Cc: qemu-devel@nongnu.org,
	Richard Henderson <richard.henderson@linaro.org>
Subject: Re: [PATCH] target/i386: Preserve flags when SETcc,
 PUSHF or CFCMOVcc faults
Date: Fri,  1 Jan 2027 16:02:48 +0100
Message-ID: <20270101150248.2262717-1-pbonzini@redhat.com>
In-Reply-To: <tencent_5D82738FE0F97939CD496FF9AA85665C0706@qq.com>
References: <tencent_5D82738FE0F97939CD496FF9AA85665C0706@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.133.124; envelope-from=pbonzini@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -38
X-Spam_score: -3.9
X-Spam_bar: ---
X-Spam_report: (-3.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.134,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 26 Dec 2026 00:57:12 -0500, Quintin Kong wrote:
> SETcc, PUSHF and CFCMOVcc can compute the flags before accessing
> memory. If the memory access then causes a page fault, QEMU restores
> the old CC_OP, although CC_SRC has already been updated.
>
> This leaves the flags in an inconsistent state, so the instruction can
> produce a wrong result when it is restarted.
>
> This issue arises in both system mode and user mode. In user mode, a
> SIGSEGV handler repairs the page and continues. In system mode, the
> guest kernel handles the fault, so the first write to a new page with
> SETcc can trigger the issue. The program just continues with a wrong
> result.
>
> We can record the updated CC_OP before the memory access, so that QEMU
> restores the correct flag state on a fault.
>
> AI-used-for: code, tests
> Signed-off-by: Quintin Kong <quintin.kong@foxmail.com>

This works, but I am undecided before changing just these instructions
or changing the actual functions responsible for updating the cc_op,
namely gen_compute_eflags() and assume_cc_op().

I need to take a closer look; the patch would be something like this:

diff --git a/target/i386/tcg/translate.c b/target/i386/tcg/translate.c
index 8b17d012610..69a5182642e 100644
--- a/target/i386/tcg/translate.c
+++ b/target/i386/tcg/translate.c
@@ -377,6 +377,7 @@ static void set_cc_op(DisasContext *s, CCOp op)
 static void assume_cc_op(DisasContext *s, CCOp op)
 {
     set_cc_op_1(s, op, false);
+    tcg_set_insn_start_param(s->base.insn_start, 1, op);
 }
 
 static void gen_update_cc_op(DisasContext *s)
@@ -866,11 +867,15 @@ static void gen_mov_eflags(DisasContext *s, TCGv reg)
     gen_helper_cc_compute_all(reg, dst, src1, src2, cc_op);
 }
 
-/* compute all eflags to cc_src */
+/*
+ * Compute all eflags to cc_src.  The instruction must not
+ * fault prior to calling this function.
+ */
 static void gen_compute_eflags(DisasContext *s)
 {
     gen_mov_eflags(s, cpu_cc_src);
     set_cc_op(s, CC_OP_EFLAGS);
+    tcg_set_insn_start_param(s->base.insn_start, 1, CC_OP_EFLAGS);
 }
 
 typedef enum {


Thanks,

Paolo


