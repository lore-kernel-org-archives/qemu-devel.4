Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F78D606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 15:05:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GDV5EkkF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjeBq-0003Ml-IA; Fri, 01 Jan 2027 10:05:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjeB5-0003Dr-D6
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 10:04:27 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjeB3-0003DQ-04
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 10:04:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798815860;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=VYGYpSpQ6i/e21qOwzWRTm69iG7/e3vhSqbVNOClxjk=;
 b=GDV5EkkFa6bIzNOjNwZQxfqm+HG13kojY89qsSa2Wet4arBNogRL/FGo/TIim42+2rafQS
 lIAtP9PBhbCXfQvLNmfrwJHfWgYgz/z0HJAPmd55yM46YUOJmHmk1IEWSxSJ8FJOLwehhG
 7b6RVrL6F99NbR5+9giUeVHbySYa2O0=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-270-NayavzJ3NLqj2LYN_cJPVQ-1; Fri,
 1 Jan 2027 15:04:16 +0000
X-MC-Unique: NayavzJ3NLqj2LYN_cJPVQ-1
X-Mimecast-MFC-AGG-ID: NayavzJ3NLqj2LYN_cJPVQ_1798815855
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 55B27180047B; Fri,  1 Jan 2027 15:04:15 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 075141800642; Fri,  1 Jan 2027 15:04:11 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: xin guo <459498995@qq.com>
Cc: qemu-devel@nongnu.org,
	mtosatti@redhat.com,
	kvm@vger.kernel.org
Subject: Re: [PATCH] target/i386/kvm: Set HV_PERF_MONITOR_AVAILABLE when vPMU
 is enabled
Date: Fri,  1 Jan 2027 16:04:10 +0100
Message-ID: <20270101150410.2264857-1-pbonzini@redhat.com>
In-Reply-To: <tencent_A450AC67B7988B2CC9288F6683A39AF7690A@qq.com>
References: <tencent_A450AC67B7988B2CC9288F6683A39AF7690A@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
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

On Sun, 27 Dec 2026 11:02:51 +0800, xin guo wrote:
> When vPMU is available, set HV_PERF_MONITOR_AVAILABLE (CPUID
> 0x40000003 EDX[2]) in the Hyper-V features leaf.
> Windows HAL checks this bit to select the hardware PMU profile source
> over DefaultProfileInterface.
>
> Signed-off-by: xin guo <459498995@qq.com>
> ---
>  target/i386/kvm/kvm.c | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/target/i386/kvm/kvm.c b/target/i386/kvm/kvm.c
> index 302621f30a..46a945d1e4 100644
> --- a/target/i386/kvm/kvm.c
> +++ b/target/i386/kvm/kvm.c
> @@ -1614,6 +1614,9 @@ static int hyperv_fill_cpuids(CPUState *cs,
>  
>      /* Not exposed by KVM but needed to make CPU hotplug in Windows work */
>      c->edx |= HV_CPU_DYNAMIC_PARTITIONING_AVAILABLE;
> +    if (cpu->enable_pmu) {
> +        c->edx |= HV_PERF_MONITOR_AVAILABLE;
> +    }
>  
>      c = &cpuid_ent[cpuid_i++];
>      c->function = HV_CPUID_ENLIGHTMENT_INFO;
> -- 
> 2.43.7

Please add a compatibility feature, so that machine types up until 11.2
can skip this new conditional.

Thanks,

Paolo


