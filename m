Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F2CA606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 23:27:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DXeh1Bw9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjm1f-0001gd-2u; Fri, 01 Jan 2027 18:27:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjm1d-0001gT-HO
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 18:27:09 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjm1a-0006mX-0x
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 18:27:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798846024;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=6nv0OClgsxiKMzMnKwZqNzA+LmFoYRDQTAmqPMslntk=;
 b=DXeh1Bw9KR81C57kOFSdj9+e92JK3WJJVcoaE7hmgRsCaJPVU7LEcC/+MzVI8tLEod4a5Y
 cHnG6Ul6VhUep8rPro+B54aEJ9TprPUoxEXBCXlsElJ3nT2RmUloqI+Zwy9vmf2qiFRxR5
 3s/MA7fSGMxTB1GYH0V7iZUWaNWKkrs=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-297-qGd-L1msMMGBBB_nQX7ckQ-1; Fri,
 1 Jan 2027 23:27:00 +0000
X-MC-Unique: qGd-L1msMMGBBB_nQX7ckQ-1
X-Mimecast-MFC-AGG-ID: qGd-L1msMMGBBB_nQX7ckQ_1798846019
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id EB05B1800678; Fri,  1 Jan 2027 23:26:58 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id A1EB11800546; Fri,  1 Jan 2027 23:26:57 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: Richard Henderson <richard.henderson@linaro.com>
Cc: Quintin Kong <quintin.kong@foxmail.com>,
	qemu-devel@nongnu.org
Subject: Re: [PATCH] target/i386: Preserve flags when SETcc,
 PUSHF or CFCMOVcc faults
Date: Sat,  2 Jan 2027 00:26:55 +0100
Message-ID: <20270101232656.2407416-1-pbonzini@redhat.com>
In-Reply-To: <42c2e45e-91de-4847-9c1e-3ac91226ec28@linaro.org>
References: <tencent_5D82738FE0F97939CD496FF9AA85665C0706@qq.com>
 <20270101150248.2262717-1-pbonzini@redhat.com>
 <42c2e45e-91de-4847-9c1e-3ac91226ec28@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
Received-SPF: pass client-ip=170.10.129.124; envelope-from=pbonzini@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -38
X-Spam_score: -3.9
X-Spam_bar: ---
X-Spam_report: (-3.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.134,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-6.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 02 Jan 2027 09:13:35 +1100, Richard Henderson wrote:
> On 1/2/27 02:02, Paolo Bonzini wrote:
>> On Sat, 26 Dec 2026 00:57:12 -0500, Quintin Kong wrote:
>>> SETcc, PUSHF and CFCMOVcc can compute the flags before accessing
>>> memory. If the memory access then causes a page fault, QEMU restores
>>> the old CC_OP, although CC_SRC has already been updated.
>>>
>>> We can record the updated CC_OP before the memory access, so that QEMU
>>> restores the correct flag state on a fault.
>> 
>> This works, but I am undecided before changing just these instructions
>> or changing the actual functions responsible for updating the cc_op,
>> namely gen_compute_eflags() and assume_cc_op().
>
> This is fraught with peril.
>
> Your best bet is to ensure zero changes happen to cc_op_* until after 
> all conditional exceptions are recognized.  Then you don't need to 
> fiddle about with the value of cc_op that was stored in i386_tr_insn_start.
>
> Indeed, we already have one incorrect usage of tcg_set_insn_start_param: 
> in do_gen_rep, we set start_param to CC_OP_DYNAMIC. If this were ever 
> to trigger, we should abort.  CC_OP_DYNAMIC is for use only within the 
> translator, whereas start_param is installing it into env->cc_op upon 
> exception unwind.

Actually no, CC_OP_DYNAMIC is valid as an instruction parameter;
x86_restore_state_to_opc() treats it as "env->cc_op must be up to date":

    if (cc_op != CC_OP_DYNAMIC) {
        env->cc_op = cc_op;
    }

In fact the first instruction(s) of the TB will always have CC_OP_DYNAMIC.

> The functions you're suggesting to edit are used very frequently, often 
> at the end of the instruction.  I cannot imagine that you could then say 
> that the value is appropriate for restarting the instruction.  I think 
> this would require quite a lot of auditing.

But yeah, I think you're right about this.  Quentin's patch relies
on the instructions not using the generic operand load infrastructure;
but I was overestimating the possibility that faults happen after
gen_compute_eflags(), and suggesting a cure that's worse than the disease.

I still would prefer to do more or less the same audit before applying
his patch though, in case there are more cases; and possibly figure out
a way to detect the problem automatically.

Paolo


