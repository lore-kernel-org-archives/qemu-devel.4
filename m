Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E69C606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 15:06:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WCo9X+o2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjeCv-00041Q-4C; Fri, 01 Jan 2027 10:06:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjeCh-00040h-P6
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 10:06:04 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjeCe-0003SL-NK
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 10:06:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798815959;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=uaPGrsh/k8MLGWnIOU5HO36S7kFP6hZmJg3fzGCIl/U=;
 b=WCo9X+o2Zo1jacXh4unTLCXjEojDAnYOGBe3eI4Peb769ddom4Z79Hk7u2uI7V2zkHIoWa
 wQfamwlfDPQQKsuxeAaFspVMmN3eEXtQmMqDAUfIyqntxAo0n0NAqjH/RE9zHRoE5jUVep
 8ZCUOPv2LnYnNxDCGkj0AWU3gjjpKMA=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-496-1YPncFscNHyyEeg6C5c8nw-1; Fri,
 1 Jan 2027 15:05:55 +0000
X-MC-Unique: 1YPncFscNHyyEeg6C5c8nw-1
X-Mimecast-MFC-AGG-ID: 1YPncFscNHyyEeg6C5c8nw_1798815955
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id D0CA6180047B; Fri,  1 Jan 2027 15:05:54 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id CE776300517A; Fri,  1 Jan 2027 15:05:53 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: ShadowMov <me@shadow.mov>
Cc: qemu-devel@nongnu.org
Subject: Re: [PATCH 0/2] target/i386/tcg: fix guest hang when entering SMM
 from real mode
Date: Fri,  1 Jan 2027 16:05:52 +0100
Message-ID: <20270101150552.2268466-1-pbonzini@redhat.com>
In-Reply-To: <20261223143435.18141-1-me@shadow.mov>
References: <20261223143435.18141-1-me@shadow.mov>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 23 Dec 2026 22:45:09 +0800, ShadowMov wrote:
> Flush the TLB on entering and exiting SMM.
> While entering and exiting SMM in real mode, the MMU index
> may remain unchanged. The CPU may fetch instructions from
> VGA RAM rather than SMRAM. With SeaBIOS and virtio-blk,
> Windows 98 can hang at the boot logo.
>
> See also: https://gitlab.com/qemu-project/qemu/-/issues/4708
>
> ShadowMov (2):
>   target/i386/tcg: flush the TLB on SMM entry and exit
>   tests/tcg/i386/system: add regression test for TLB flushing on SMM
>     entry

Applied patch 1, thanks.

Paolo

>  target/i386/tcg/system/smm_helper.c |  8 +++++
>  tests/tcg/i386/system/meson.build   | 10 ++++++
>  tests/tcg/i386/system/smm-tlb.S     | 50 +++++++++++++++++++++++++++++
>  tests/tcg/x86_64/system/meson.build |  1 +
>  4 files changed, 69 insertions(+)
>  create mode 100644 tests/tcg/i386/system/smm-tlb.S
>
>
> base-commit: 096b0687e608d8b29fb16768af27c46bb4a44da1
> -- 
> 2.54.0 (Apple Git-157)


