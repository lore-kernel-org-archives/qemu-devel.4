Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60C55606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 09:42:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iEmNUU4l;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=AY9tgMhs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgIr6-0008OG-Px; Wed, 23 Dec 2026 04:41:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xgIr5-0008O1-7O
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 04:41:55 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xgIr3-0003Fc-5R
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 04:41:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798018912;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=nZIFwDWWjL7zBvMP/pYXigDhc/q2jZnNPYyw5e3pHmM=;
 b=iEmNUU4lm0I8+BnRnG7qmFPt5+IInJ3KQuEN/lbiWLm+VI0h7DHWpIlE/YDizZMHjdEgUj
 q3Q9kieF5vb+FpPFBifs9BJF3b853ryG4Wrc/JVfSv4CohzBBZpCvkIi+WiUPoWtaCHT6E
 Ch3Svnu76l+XpfwQBvC1jDzmYQnap0s=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-340-2ScgFWAYMbiIo2PXa4l7hg-1; Wed, 23 Dec 2026 09:41:50 +0000
X-MC-Unique: 2ScgFWAYMbiIo2PXa4l7hg-1
X-Mimecast-MFC-AGG-ID: 2ScgFWAYMbiIo2PXa4l7hg_1798018909
Received: by mail-wm1-f71.google.com with SMTP id
 5b1f17b1804b1-4a1fdde384cso9635845e9.3
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 01:41:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798018909; x=1798623709; darn=nongnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=nZIFwDWWjL7zBvMP/pYXigDhc/q2jZnNPYyw5e3pHmM=;
 b=AY9tgMhsN9aAbGa0455EekHDRXVjxh0RWJOcKQsyDJjhgoY578LWvOeKTWVCetBwBl
 NTfibZHrJweS3efXUvbN65T0vVmswmHgwPVe1LN5UIgdGI2MrCagVVXQAYu8kUoazZ6g
 eU3UlEgVVXC41KmxAEiwzLnipIeYeewOMmLytRL2TW6ov9m5xcJEySoGHcnFV2ESMNlc
 EDzwjePT87hBZVT/EXK4fF1hM5Bh7OM9gj2OdwXkYpPN3fsqqBooU9fEraM6dHwaB3YV
 tvhCjiaTjLlalKwPIKNQTG+Ujp8En0rcA1qtVyPJsg2tddgY+PFm5EvO860TW5s50nMM
 8CHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798018909; x=1798623709;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=nZIFwDWWjL7zBvMP/pYXigDhc/q2jZnNPYyw5e3pHmM=;
 b=IvJ3vTztQLofxNhRQyDMLKfKR6rySR4CNXPPF2nYSi9wFCj+zE5+Nd/BFqiohmYWp8
 D9+d3kZaySFrQ1FXXmlEO1fyDsgfroUu85MZqOiIlephtCrdqzQpq9kJRjD+IBNcyiKj
 w5LPDSpOEODWtBGSssI9sB4QVd8/L30FV8ShGiYsKMD9aX9YkLyq7IapR/+bUMzFKH4r
 TXXmWCvMqG7fU/3RmxMaCIo+F0HH+vOmYPntDn1XqrAhZhP18jokEbWZXVEcf8stjL9T
 k4kLdTiWkjYRcsQytX+arAD2hNJ48G07YN8WPtSpTXcTKu/g53LQvfZaXhpGVFaFXhpj
 NhPg==
X-Gm-Message-State: AB4q+uHg9VrapUIRZytFWUKJvOwBHyticQtHDgLKOM/5wyiRjvx+YhK4
 qQR21B517MNulx0WupbqT9QzsXElrrQOvgd24AwZev5BbVdBZP6I1isepUueNiIb9XbFzwg6dZo
 8eBjq+duX6kDVsIJ+ZXkebigJDgyZYNP8InT9EwHIxrBnLIwiSaeT3JtqDnmASasO
X-Gm-Gg: AZFdTZdBjupx38riooUrHRcRHdfjyNjOKCsYhh0QYT/2+Vv8k2sJCRP1ARZYz1+ZsoZ
 gYT/2mhhvqMbWpo0DWnpyei6Hq2KfuEZ++v8qJvFaqGIImNqdF2yMPng69AL/QidqDroFCyZel8
 pd/Z0YpXQeF5RnVkt/KBVMEheT90Fg/8oz6uJaYG3En+RCERsl9+UMe/4NsuF4qn52pF2FI53Iy
 LRdXErPGnhd7uIv755/XPl580i+HLw5c9eZJrDcHkuiIsV3wbzMLXko+5aPrIwh0YKTlh3An2eD
 wjGw3s8vltI0VtYKMZieIqSMPiSKexyhfJ6Mj7lrrSILY9LSetRzC1rpZHbaWkdeMp4v8GK0XEG
 6Nmn67pBBqKXB0gG5wNZpOB845NJXPWygY+qgguzQSbv171jlCKRdoQ==
X-Received: by 2002:a05:600c:a47:b0:4bb:e7e2:ad1b with SMTP id
 5b1f17b1804b1-4bdcf8b79d0mr97757325e9.6.1798018908418; 
 Wed, 23 Dec 2026 01:41:48 -0800 (PST)
X-Received: by 2002:a05:600c:a47:b0:4bb:e7e2:ad1b with SMTP id
 5b1f17b1804b1-4bdcf8b79d0mr97756535e9.6.1798018907575; 
 Wed, 23 Dec 2026 01:41:47 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eedde09e1asm24493348f8f.5.2026.12.23.01.41.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 01:41:47 -0800 (PST)
Date: Wed, 23 Dec 2026 04:41:44 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Oscar Alejandro =?iso-8859-1?Q?S=E1nchez?= Lucero <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org
Subject: Re: [PATCH 3/3] hw/virtio: check descriptor availability in packed
 chain traversal
Message-ID: <20261223044005-mutt-send-email-mst@kernel.org>
References: <20261223-b4-virtio-fixes-v1-0-f488396448fa@gmail.com>
 <20261223-b4-virtio-fixes-v1-3-f488396448fa@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261223-b4-virtio-fixes-v1-3-f488396448fa@gmail.com>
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

On Wed, Dec 23, 2026 at 07:36:25AM +0000, Oscar Alejandro Sánchez Lucero wrote:
> When traversing a chained direct descriptor list in a packed virtqueue,
> virtqueue_packed_read_next_desc() advances the ring index and wraps
> around vq->vring.num without updating the wrap counter or verifying
> that the continuation descriptor is actually available for the current
> wrap phase.

So?

> Track the wrap counter across ring wrap in
> virtqueue_packed_read_next_desc() and verify is_desc_avail() on each
> continuation descriptor, reporting virtio_error() if an unavailable
> slot is encountered. Also handle VIRTQUEUE_READ_DESC_ERROR properly in
> virtqueue_packed_get_avail_bytes(), virtqueue_packed_pop(), and
> virtqueue_packed_drop_all().

commit log should look like this:


Currently.... so.... but .... as a result .... .
To fix, ..... now .... so .... .


> Buglink: https://gitlab.com/qemu-project/qemu/-/work_items/5234
> Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
> ---
>  hw/virtio/virtio.c | 31 ++++++++++++++++++++++++++++---
>  1 file changed, 28 insertions(+), 3 deletions(-)
> 
> diff --git a/hw/virtio/virtio.c b/hw/virtio/virtio.c
> index 5c91dc1594..914ac1e25f 100644
> --- a/hw/virtio/virtio.c
> +++ b/hw/virtio/virtio.c
> @@ -1403,6 +1403,7 @@ static int virtqueue_packed_read_next_desc(VirtQueue *vq,
>                                             *desc_cache,
>                                             unsigned int max,
>                                             unsigned int *next,
> +                                           bool *wrap_counter,
>                                             bool indirect)
>  {
>      /* If this descriptor says it doesn't chain, we're done. */
> @@ -1416,10 +1417,16 @@ static int virtqueue_packed_read_next_desc(VirtQueue *vq,
>              return VIRTQUEUE_READ_DESC_DONE;
>          } else {
>              (*next) -= vq->vring.num;
> +            *wrap_counter ^= 1;
>          }
>      }
>  
>      vring_packed_desc_read(vq->vdev, desc, desc_cache, *next, false);
> +    if (!indirect && !is_desc_avail(desc->flags, *wrap_counter)) {
> +        virtio_error(vq->vdev, "Desc next at %u is not available", *next);
> +        return VIRTQUEUE_READ_DESC_ERROR;
> +    }
> +
>      return VIRTQUEUE_READ_DESC_MORE;
>  }
>  
> @@ -1451,6 +1458,7 @@ static void virtqueue_packed_get_avail_bytes(VirtQueue *vq,
>          unsigned int i = idx;
>          int rc;
>          unsigned int max = vq->vring.num;
> +        bool chain_wrap_counter = wrap_counter;
>  
>          desc_cache = &caches->desc;
>  
> @@ -1514,9 +1522,13 @@ static void virtqueue_packed_get_avail_bytes(VirtQueue *vq,
>              }
>  
>              rc = virtqueue_packed_read_next_desc(vq, &desc, desc_cache, max,
> -                                                 &i, desc_cache ==
> +                                                 &i, &chain_wrap_counter,
> +                                                 desc_cache ==
>                                                   &indirect_desc_cache);
>          } while (rc == VIRTQUEUE_READ_DESC_MORE);
> +        if (rc == VIRTQUEUE_READ_DESC_ERROR) {
> +            goto err;
> +        }
>  
>          if (desc_cache == &indirect_desc_cache) {
>              address_space_cache_destroy(&indirect_desc_cache);
> @@ -1910,6 +1922,7 @@ static void *virtqueue_packed_pop(VirtQueue *vq, size_t sz)
>      VRingPackedDesc desc;
>      uint16_t id;
>      int rc;
> +    bool wrap_counter;
>  
>      address_space_cache_init_empty(&indirect_desc_cache);
>  
> @@ -1929,6 +1942,7 @@ static void *virtqueue_packed_pop(VirtQueue *vq, size_t sz)
>      }
>  
>      i = vq->last_avail_idx;
> +    wrap_counter = vq->last_avail_wrap_counter;
>  
>      caches = vring_get_region_caches(vq);
>      if (!caches) {
> @@ -2005,9 +2019,13 @@ static void *virtqueue_packed_pop(VirtQueue *vq, size_t sz)
>          }
>  
>          rc = virtqueue_packed_read_next_desc(vq, &desc, desc_cache, max, &i,
> +                                             &wrap_counter,
>                                               desc_cache ==
>                                               &indirect_desc_cache);
>      } while (rc == VIRTQUEUE_READ_DESC_MORE);
> +    if (rc == VIRTQUEUE_READ_DESC_ERROR) {
> +        goto err_undo_map;
> +    }
>  
>      if (desc_cache != &indirect_desc_cache) {
>          /* Buffer ID is included in the last descriptor in the list. */
> @@ -2091,6 +2109,8 @@ static unsigned int virtqueue_packed_drop_all(VirtQueue *vq)
>  
>      while (vq->inuse < vq->vring.num) {
>          unsigned int idx = vq->last_avail_idx;
> +        bool wrap_counter = vq->last_avail_wrap_counter;
> +        int rc;
>          /*
>           * works similar to virtqueue_pop but does not map buffers
>           * and does not allocate any memory.
> @@ -2102,10 +2122,15 @@ static unsigned int virtqueue_packed_drop_all(VirtQueue *vq)
>          }
>          elem.index = desc.id;
>          elem.ndescs = 1;
> -        while (virtqueue_packed_read_next_desc(vq, &desc, desc_cache,
> -                                               vq->vring.num, &idx, false)) {
> +        while ((rc = virtqueue_packed_read_next_desc(vq, &desc, desc_cache,
> +                                                     vq->vring.num, &idx,
> +                                                     &wrap_counter, false)) ==
> +               VIRTQUEUE_READ_DESC_MORE) {
>              ++elem.ndescs;
>          }
> +        if (rc == VIRTQUEUE_READ_DESC_ERROR) {
> +            break;
> +        }
>          /*
>           * immediately push the element, nothing to unmap
>           * as both in_num and out_num are set to 0.
> 
> -- 
> 2.53.0
> 

