Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70A66606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 09:55:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PgSvLZib;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Ynvi9ESt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgfXC-0003Q2-LT; Thu, 24 Dec 2026 04:54:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xgfWz-0003Hi-7d
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 04:54:42 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xgfWx-0004S8-AP
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 04:54:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798106078;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=GWOub3JaYNwvPIxKXkpQwrAupinVxfRqfUsSFWgEDSo=;
 b=PgSvLZibWuhNqF0B6pQjCZ8uACAEIGBMwiYBwWHu3Wuc6dPBj/aSvvK429olkgAon/hshF
 JMvblc/HTK/vngmX8L5y4u9SjAH6kw30q6XoKaEWG93Ggia011DIIz6cycmxYoeJBSLxtk
 F/nJ1lfoHnd4FbEQX32mKrqS5dagdTM=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-284-AftBvkFgMS-bXOjVtitd1A-1; Thu, 24 Dec 2026 09:54:35 +0000
X-MC-Unique: AftBvkFgMS-bXOjVtitd1A-1
X-Mimecast-MFC-AGG-ID: AftBvkFgMS-bXOjVtitd1A_1798106074
Received: by mail-wr1-f69.google.com with SMTP id
 ffacd0b85a97d-4f14cc729c1so619473f8f.0
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 01:54:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798106074; x=1798710874; darn=nongnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=GWOub3JaYNwvPIxKXkpQwrAupinVxfRqfUsSFWgEDSo=;
 b=Ynvi9EStOAgi+N3c74mnY+nAD2U5pVg1pGTlL7W/1LAu13moK5mJKewqIj5rB50gJs
 0rkL7kLAoIa56qeHfYDwecitRm2Z3O5SAxqXK0z3Ab5J6q99prcpjs360FtgEeDNv4o2
 PpxmmqrrtPT6LsJRkJOpZj1Tuy9jNLNFbVk53Y5htkqAarwQq94H4Ga1F2AO/im7UCDv
 u+UEylgYiBHENKofvxEs8+SjlmqXwo7MeX/DYVjHA1X2nrHxqBygFYAmxa4Z+LyKb827
 vvdW7UZUXtcSt+7notQm9U15+eaaUVRxAqkINRhcJ/uWSCX8u4qLHGSFhdkEePuZ0+De
 bs8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798106074; x=1798710874;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=GWOub3JaYNwvPIxKXkpQwrAupinVxfRqfUsSFWgEDSo=;
 b=LvO11vbYaiakCD0gWRaMDguebmsbO3CG4v20U2ONrrdXNGDvWpvDfzGjgr6EBVTJJP
 1o1GxdzZhuKRe5NoUUTGfHJdKBYvqvbyAux5QdR9+yJckPONUzddzUoH6kin6A/r4f0b
 RdCv4tp71DM9ApUT5cE2TBZEoolqFAz6bor9TQaAvEQKlRpZcxSKBLg44oWTbGVZN5qF
 0ZQ1U/l3iCG5YGvxnZFmE9Hl/yrxaBgS1NkdkIutU9QZe+rhFJe4t6pR75ePocKR6A8/
 p50vK5uyg5UApnXcXSgRYs9AOnCc3nCYVTXd13mqgLfb6jflW7OcPPl18aKps/XaSDVu
 va9A==
X-Gm-Message-State: AB4q+uHfD9Iogs1jx1au5neQZa7H93Nxd5jkdWJlWqKYIrqyg9pcFnZC
 oA3jbmIeM8kZQPP3FhGAlCH51Oivy41lyL1fi6/XdpertoAO6VT1xX86dfT9kc/fft7Pzxj/48c
 RlPSyMyHk2UNSCI7uzWKPo4CQvVjGgWdT44g3KN1+djMr9WKt6R2oowx0
X-Gm-Gg: AZFdTZe2cEKZjoHf3enwo2DNM1A3+zHhhOjo9Yc0mUN8qr0dcSsV3sn61tX3R0w9IYE
 ltm9Rqvsj+g+N/fdBoMG74jHRcwwre0L+zdrAKzbNk01ZNsF7Vm9/roXosV7peLK6GqG6niaSCn
 UMvlMals1HjIzDXP/WGuWLsBrbKxFRg9r8GyC5wEDIgNnr6b9hdfIqEzuFbcnw8yGT/jz2j5t2U
 ez9jxxviJzr+0JO2RcK8TfKvD5a6JGueAIz934rxpNfladgirU+TM89ssiD+6S14RbZbJFvDPGY
 98ATc9bnkqe/QcAcu4g6mV40+uLUKR5GOMCl6YJlL9Wy8imk7Y4jq1kKKskemh9C9pjwa2k1zhr
 vSCT8pUehTzscD1b3Wa9BNTQViCN+uhjFuMLVEqQLReGC5E18ks9aNQ==
X-Received: by 2002:adf:e013:0:10b0:4e2:b53c:87b9 with SMTP id
 ffacd0b85a97d-4eff7c29f96mr12292481f8f.25.1798106073911; 
 Thu, 24 Dec 2026 01:54:33 -0800 (PST)
X-Received: by 2002:adf:e013:0:10b0:4e2:b53c:87b9 with SMTP id
 ffacd0b85a97d-4eff7c29f96mr12292459f8f.25.1798106073375; 
 Thu, 24 Dec 2026 01:54:33 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff9fd21dasm19441851f8f.47.2026.12.24.01.54.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 01:54:32 -0800 (PST)
Date: Thu, 24 Dec 2026 04:54:30 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Oscar Alejandro =?iso-8859-1?Q?S=E1nchez?= Lucero <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org
Subject: Re: [PATCH v2 2/3] hw/virtio: reject invalid indirect descriptor
 flags in packed rings
Message-ID: <20261224045317-mutt-send-email-mst@kernel.org>
References: <20261224-b4-virtio-fixes-v2-0-3ba57d4dc0d0@gmail.com>
 <20261224-b4-virtio-fixes-v2-2-3ba57d4dc0d0@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261224-b4-virtio-fixes-v2-2-3ba57d4dc0d0@gmail.com>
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 09:40:26AM +0000, Oscar Alejandro Sánchez Lucero wrote:
> Currently, QEMU accepts outer descriptors that combine indirect and chaining flags,
> as well as nested indirect entries inside an indirect table. Consequently, a
> buggy or malicious guest can chain multiple indirect tables or
> trigger unexpected descriptor walks instead of failing cleanly.
> 
> To fix this, abort with an error when indirect and next flags appear
> together or when an indirect flag is found inside an indirect table.

That's quite a lot of code on data path, why are we bothering?

> Buglink: https://gitlab.com/qemu-project/qemu/-/work_items/5234
> Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
> ---
>  hw/virtio/virtio.c | 22 ++++++++++++++++++++++
>  1 file changed, 22 insertions(+)
> 
> diff --git a/hw/virtio/virtio.c b/hw/virtio/virtio.c
> index 2f1a6bee19..5c91dc1594 100644
> --- a/hw/virtio/virtio.c
> +++ b/hw/virtio/virtio.c
> @@ -1460,6 +1460,11 @@ static void virtqueue_packed_get_avail_bytes(VirtQueue *vq,
>          }
>  
>          if (desc.flags & VRING_DESC_F_INDIRECT) {
> +            if (desc.flags & VRING_DESC_F_NEXT) {
> +                virtio_error(vdev, "Indirect descriptor with NEXT flag");
> +                goto err;
> +            }
> +
>              if (!desc.len || (desc.len % sizeof(VRingPackedDesc))) {
>                  virtio_error(vdev, "Invalid size for indirect buffer table");
>                  goto err;
> @@ -1487,6 +1492,12 @@ static void virtqueue_packed_get_avail_bytes(VirtQueue *vq,
>          }
>  
>          do {
> +            if (desc_cache == &indirect_desc_cache &&
> +                (desc.flags & VRING_DESC_F_INDIRECT)) {
> +                virtio_error(vdev, "Nested indirect descriptor");
> +                goto err;
> +            }
> +
>              /* If we've got too many, that implies a descriptor loop. */
>              if (++num_bufs > max) {
>                  virtio_error(vdev, "Looped descriptor");
> @@ -1934,6 +1945,11 @@ static void *virtqueue_packed_pop(VirtQueue *vq, size_t sz)
>      vring_packed_desc_read(vdev, &desc, desc_cache, i, true);
>      id = desc.id;
>      if (desc.flags & VRING_DESC_F_INDIRECT) {
> +        if (desc.flags & VRING_DESC_F_NEXT) {
> +            virtio_error(vdev, "Indirect descriptor with NEXT flag");
> +            goto done;
> +        }
> +
>          if (!desc.len || (desc.len % sizeof(VRingPackedDesc))) {
>              virtio_error(vdev, "Invalid size for indirect buffer table");
>              goto done;
> @@ -1958,6 +1974,12 @@ static void *virtqueue_packed_pop(VirtQueue *vq, size_t sz)
>      do {
>          bool map_ok;
>  
> +        if (desc_cache == &indirect_desc_cache &&
> +            (desc.flags & VRING_DESC_F_INDIRECT)) {
> +            virtio_error(vdev, "Nested indirect descriptor");
> +            goto err_undo_map;
> +        }
> +
>          if (desc.flags & VRING_DESC_F_WRITE) {
>              map_ok = virtqueue_map_desc(vdev, &in_num, addr + out_num,
>                                          iov + out_num,
> 
> -- 
> 2.53.0
> 

