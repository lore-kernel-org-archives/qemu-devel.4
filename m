Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3B44606A333
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 19:46:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=K+RN0FUI;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Z/L8CF2B
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg5nc-0006UC-CI; Tue, 22 Dec 2026 14:45:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xg5nZ-0006Rp-Os
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 14:45:26 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xg5nX-00029d-Ig
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 14:45:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797968716;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=8LLG4Y4aJLYUCeTtEFhH1f6WH9aWnVtAlcunAsQNnig=;
 b=K+RN0FUIOGd6s2DoVlo6ylxDGq78QB+rObDJ0Gu5S364zdxPq3cExh2mPMYdS4ovtRqkRt
 EG28sdeM5phIpD7FLumWpOdQN9BflDuNpinH4bYijiSlYzPWmufrn3pKPV1LFeW0JCi9cF
 C9sQitWm21VbS35XY9T99uQItkkCS4E=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-140-4M5Ws_0LP7GHvoT6HiU2jw-1; Tue, 22 Dec 2026 19:45:14 +0000
X-MC-Unique: 4M5Ws_0LP7GHvoT6HiU2jw-1
X-Mimecast-MFC-AGG-ID: 4M5Ws_0LP7GHvoT6HiU2jw_1797968713
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-4eff4679169so623471f8f.1
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 11:45:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797968713; x=1798573513; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=8LLG4Y4aJLYUCeTtEFhH1f6WH9aWnVtAlcunAsQNnig=;
 b=Z/L8CF2BHTfKSTxYCFJC8qtEuwUlty66w3eWj6qM1IfM3l98wQoO680GqLz/7C67cf
 LwDOQnyd8Q2xo+qWsxVMkeKicoX+GsCeMuMyojQ7il5twYUIIEPMOMwBOOTOk4zW0FQ9
 FJgsJ36pwYJhoLjbCnzMTtNNXVTjHyGcnBVobH0nmlbUiXSH4IyPgWDdIzKflpnJemdP
 c17CII3m+QIyYGWiI10xq3G3a53RD2TvXeH3+mX8JeDKgolgb7bl0A+8EnROANRBqFss
 MKbi9Sv8hRIzWvsQxLX+y70DvWxGKRSogLeTSz2S/LFFty62YDDnIG9h5/CVWVdqtHkG
 j19w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797968713; x=1798573513;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8LLG4Y4aJLYUCeTtEFhH1f6WH9aWnVtAlcunAsQNnig=;
 b=p4ByUGniV+uO0U0QCwOxB/2q8xvdu86zuexmGD4nbIuXrSIm6p+6VnbtdVaLB3rrqp
 iEoK+qqX+xqzkNpAJl+kR5uQji7vxdy3QSRiUssLaiqzzhOSqjE8TTn9Z5nfs8pNp2yI
 GXti4iEfQ9tdn5gmVWSt9jYWa+P05ZTFHW1G03Z2MFWNeD4hm7AbaO351KO932TewefY
 o7GDHlNlFXj/J0G6W8wDjRr6nS3/Z3biwllNLffCKKAPW5RBxqkceNYJeJy3jBHTxzcF
 NKA7O/KllbnPOAkghqenmspHOeHN+kSEXWEYa0aw+5H5UvR9K5X5yklBBfIJfKVOsi0R
 6Q0A==
X-Gm-Message-State: AB4q+uFGnZqG5WZZv8ncXhXMHc2HoQaBbfLTJmiLJLIZoWXlTNd0uF+9
 26BH3xJ5tpyDaAe1f2M8VBJVMJVz3HLCAlBoaIKwgkBcFc1ezeasSK9TckcYYHjWHS9rgYb/iVy
 j3Cc6oXK/8ygfVZVsvSs02KeJns//sEmmg7YPOIZpvpe0kHX9a91mFhoI
X-Gm-Gg: AZFdTZfKoLHPfr3aG3Shq3TguFBIJh2atN8sG5pcV46i1fJdeZaQTClzYvJH7kyoFoe
 Fqo28INZNHZcd03iOC4+QbyVd+SgHJroBTryYvDcy+Yi5POjLxyt7K5+C7hzm5hantmH4+ve0OO
 V3vHMrvz7ruiMqLlPpLpzfrCBE8eZ5hg4Y1S+/tjhh7EdFevKBEBM9v0UX8/L3bGCQotiPPElOw
 DHP9nESfCpiJHWs/Xyz+CXaNEDvqm8iRp4vIehbWU2yFI9gMcH63OF6bS/zroCObsscZKjfEVgH
 1qgz/+mgt7HYWPpW2mjaQr11lCBhTsHOEYsnyAAHakDo4oKmVjuB9LSRYowG8eznAfqQb21BwPH
 0y4Ca0SC4Ht3LDNg9s1eQ/sHk1TXKTiTxgvLC3ced75Zb0cx3n7QiNw==
X-Received: by 2002:a05:6000:3109:b0:4ee:88d2:a572 with SMTP id
 ffacd0b85a97d-4effbcca68emr5621412f8f.44.1797968712712; 
 Tue, 22 Dec 2026 11:45:12 -0800 (PST)
X-Received: by 2002:a05:6000:3109:b0:4ee:88d2:a572 with SMTP id
 ffacd0b85a97d-4effbcca68emr5621369f8f.44.1797968712095; 
 Tue, 22 Dec 2026 11:45:12 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f134463fdesm4765101f8f.18.2026.12.22.11.45.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 11:45:11 -0800 (PST)
Date: Tue, 22 Dec 2026 14:45:09 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Ayrton Munoz <a.munoz3327@gmail.com>
Cc: qemu-devel@nongnu.org, manos.pitsidianakis@linaro.org,
	kraxel@redhat.com
Subject: Re: [PATCH] virtio-snd: check period_bytes is non-zero
Message-ID: <20261222144416-mutt-send-email-mst@kernel.org>
References: <20261222144323.26979-1-a.munoz3327@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222144323.26979-1-a.munoz3327@gmail.com>
Received-SPF: pass client-ip=170.10.133.124; envelope-from=mst@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -38
X-Spam_score: -3.9
X-Spam_bar: ---
X-Spam_report: (-3.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.106,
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 09:43:22AM -0500, Ayrton Munoz wrote:
> Check if period_bytes is zero before checking if it divides buffer_bytes.
> This avoids undefined behavior when computing buffer_bytes % period_bytes.
> Without this a virtio-snd driver in the guest kernel can crash QEMU with
> SIGFPE on x86 hosts.
> 
> Fixes: 9a0f03f81575 ("virtio-snd: period_bytes divides buffer_bytes")
> Signed-off-by: Ayrton Munoz <a.munoz3327@gmail.com>
> ---
>  hw/audio/virtio-snd.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/hw/audio/virtio-snd.c b/hw/audio/virtio-snd.c
> index 750f9b961e..69f2f19fe4 100644
> --- a/hw/audio/virtio-snd.c
> +++ b/hw/audio/virtio-snd.c
> @@ -380,7 +380,7 @@ uint32_t virtio_snd_set_pcm_params(VirtIOSound *s,
>          return cpu_to_le32(VIRTIO_SND_S_BAD_MSG);
>      }
>  
> -    if (le32_to_cpu(params->buffer_bytes)
> +    if (params->period_bytes == 0 || le32_to_cpu(params->buffer_bytes)

break line after || pls

>          % le32_to_cpu(params->period_bytes) != 0) {
>          error_report("%s: 5.14.6.6.3.2 period_bytes MUST be a divider of "
>                       "buffer_bytes, i.e. buffer_bytes %% period_bytes == 0. "

