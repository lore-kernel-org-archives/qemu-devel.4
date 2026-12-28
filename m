Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA2BB606A31F
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 10:03:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XhnAQrC7;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Cjb3iqzH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xi7Ya-0008E8-9x; Mon, 28 Dec 2026 05:02:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xi7YZ-0008Dw-09
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 05:02:19 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xi7YW-0000eu-U9
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 05:02:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798452134;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=2mSVL0y+QDK0H4wxg/7NV3SRpDR9zyz7okkT/jquJQM=;
 b=XhnAQrC7ix1sg9YYg+A2Vuu4B4FhTpifKU09dKj+Jg0bj814ALG1STl9isZBg8ExI7GeU9
 hiIRbZOkU+AH/eHR5EjeuiSQdgEnWMiktH4FSILuX42/m5Mjmc0ZaY4a9RFyPLGz3ghwij
 lq9IOg/mWU3/q9PS6gQrEQSs4YmEJoE=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-481-8NfW2kMNNt2VXQ_ZzOg_kw-1; Mon, 28 Dec 2026 10:02:13 +0000
X-MC-Unique: 8NfW2kMNNt2VXQ_ZzOg_kw-1
X-Mimecast-MFC-AGG-ID: 8NfW2kMNNt2VXQ_ZzOg_kw_1798452132
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-4bdbed9233bso34659475e9.0
 for <qemu-devel@nongnu.org>; Mon, 28 Dec 2026 02:02:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798452132; x=1799056932; darn=nongnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=2mSVL0y+QDK0H4wxg/7NV3SRpDR9zyz7okkT/jquJQM=;
 b=Cjb3iqzHDIDUoVDUULymdXQAEB+vevECS7UOOma/IefcVpO6vWCTbT75jmZ0p7lvu7
 kowXJ3v8r6Br6bnf0JHpqb025UQxN/TQkHgJyd2yQp8kmXMvBb1jeu11lPzDNv85d2uY
 Wf/qRsFNuSKfoR+hb+2o+ZyIf3+qRoa2XWHgQY37MR38SytDXGJdR+g0WJ9asVuzQM7z
 omWSqaQbY9fJYZsFA2PMqvcypufJJDxQOjrAbAGnyhoAnBUVb5GLN3WDpnl0srCSQMD+
 ZRFLo0uXEVRinOFW8Cw0J8eK7Xo4EQmfPKCPQJMbBEqivnbZy+YA6jlp9GyuEdiemHpr
 b/+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798452132; x=1799056932;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=2mSVL0y+QDK0H4wxg/7NV3SRpDR9zyz7okkT/jquJQM=;
 b=A+BF3BtiUI3fsTL712lKaQhJc0SAiuobNXQOS+0LJ8H4XAAJUNb+n1EjZUth8GU1Rq
 7qMXTeG7u/VyhnpiRt+MeIgJB0MozJb3fDyEq6iF+kXLmS15djNvj6lV6pMpJWQq3CkH
 TbxdHgxlw8GksiWiqygbyzN2MDZwOQa8WHIePmsb3ej3jp0sOkO7RNiAfATdXxRKNioN
 kEJRWfIWfCIZTYxf9QgwtlMGxKibkmXgzXzMvZnTLgMPPDOlQ0SsSd+MLj0nitaw/2tr
 2rwiaShgu31dd6cWO0E2r/ph4gStlmyqAKGGkyDXzhuc1H5vGQEKX78WqCZ6wxfq8W7S
 fm7Q==
X-Gm-Message-State: AB4q+uEl/iXzYYhNJoB6UYu5Ai2MKIH8H2GTsf/T8F+NIqA5TE3gpTWW
 sITQrw+EYcOlLVVt8RSVj41QvM38GC0nd/Ib6G4bs+QA9yK1mM76pBAIl6UMxQaMpRCT2aZFXxn
 RF7VEnTB77KZr9A18bR6uBE4NLiF1UE7Bo86BLEo5RJOV5ktzTk+PJES0
X-Gm-Gg: AZFdTZeSokJZl/6M9xYGDBATb4AJ1ONjZdsV500di1Klv0G0D7KA0V5/CXIMh1JTabI
 IARWlXJR4wtu4iLYWRhPzMo/XwhJK4+bmkwJ389HPmQS6B/kO+d3YPRIv8VRHrcpWShfdAjUx9q
 w0a7sx+DXYi/vO97lGTgPQdF5qBAtRS6f78hfJCRFJ1YDnydGJblzMKQoyQNFfxItxqmoIHQI86
 vEGoR0oh2Qhd3iqtrqaInaw50/jGo6zYi4V2amGIh6KYRDoR0GTrvDiqWMi/ZPJ8X3Qd5a+bLE0
 gQbtkdiD09zVUPuIbtXY8QJNVOseWZOIKpegRvb/k9vrpMWXCG3rOd6+Uv4Ci9vESzKGEj7MOJA
 og1JoqfpzGrmsQnXe6jzMDe4FHzg99O6uB2aIkZrXYyd6zCaMPb766w==
X-Received: by 2002:a05:600c:310e:b0:4bc:3ac7:ad24 with SMTP id
 5b1f17b1804b1-4bdcf8cc5f5mr329953405e9.19.1798452131358; 
 Mon, 28 Dec 2026 02:02:11 -0800 (PST)
X-Received: by 2002:a05:600c:310e:b0:4bc:3ac7:ad24 with SMTP id
 5b1f17b1804b1-4bdcf8cc5f5mr329952855e9.19.1798452130848; 
 Mon, 28 Dec 2026 02:02:10 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcc57fe06sm539565675e9.1.2026.12.28.02.02.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 02:02:10 -0800 (PST)
Date: Mon, 28 Dec 2026 05:02:07 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Bibo Mao <maobibo@loongson.cn>
Cc: qemu-devel@nongnu.org, SongGao17746591750@163.com,
 Xianglai Li <lixianglai@loongson.cn>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>,
 Tianrui Zhao <zhaotianrui@loongson.cn>, Huacai Chen <chenhuacai@kernel.org>
Subject: Re: loongarch64: KVM support in TCG
Message-ID: <20261228050026-mutt-send-email-mst@kernel.org>
References: <20261227081507-mutt-send-email-mst@kernel.org>
 <254187ee-a4d1-483f-82d4-275ebbbcbc57@loongson.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <254187ee-a4d1-483f-82d4-275ebbbcbc57@loongson.cn>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=mst@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -45
X-Spam_score: -4.6
X-Spam_bar: ----
X-Spam_report: (-4.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.779,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=-1, RCVD_IN_MSPIKE_WL=-0.01,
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 09:17:03AM +0800, Bibo Mao wrote:
> 
> 
> 在 2026/12/27 21:25, Michael S. Tsirkin 写道:
> > Season's greetings!
> > 
> > So, I wanted to test kvm loongarch64 support, and had no hardware. What
> > to do but vibe code LVZ support in QEMU TCG, then boot linux with kvm
> > within that?  I did just that, and L2 QEMU it boots L2 linux to shell
> > within kvm and seems stable so far, I am using it for my testing.
> > KVM unit tests pass, too.
> > 
> > If someone else has the same need, the patch is here:
> > 
> > https://git.kernel.org/pub/scm/virt/kvm/mst/qemu.git/log/?h=kvm-tcg/loongarch64
> > 
> > Question to maintainers: is there interest in upstreaming it?  According
> > to the new QEMU policy, I'm supposed to get maintainer commitment before
> > working on it since it's LLM generated.  Naturally, I'll review myself
> > before posting.
> yes, we are doing LVZ support in TCG mode. Since it is a big patch, we are
> going to merge it by steps, such as merge modified framework APIs and some
> common header files with LVZ support at first, and then LVZ c code in next
> step.
> 
> Regards
> Bibo Mao


Sounds like you have it well in hand, good. Maybe my branch will be
helpful for you as a reference then. Thanks.


> > 
> > If no one wants to look at 1.5K lines of LLM generated code, I
> > understand, and that's ok too.
> > 
> > Thanks!
> > 

