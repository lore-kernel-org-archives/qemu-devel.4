Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D63A4606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 09:59:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YnBlm6Nz;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=sj8T1XCG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgfay-0004Ji-FA; Thu, 24 Dec 2026 04:58:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xgfav-0004JH-NM
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 04:58:45 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xgfat-0006fE-JW
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 04:58:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798106322;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=u4HVjvX1JpxsBII8JW1HIqUp2YaBp84rfVm7uVi+lnY=;
 b=YnBlm6NzL+pumqdj693025iuRg8pSbjPMN5qmXJA7N/lTyW7G+WlRzBT5Z7ZvFDouWook6
 yeJYdJHmZElyIwHUJt1sBhQCr8+TivLaipc4RuFQoTNIz2UkLtFYmFB69iOWb5O3LhnmzV
 DtdDvmYi37HuUowdl4DbhPKzfFPkMaI=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-397-azlNDdSjOfa3Gj9o-cSEFQ-1; Thu, 24 Dec 2026 09:58:40 +0000
X-MC-Unique: azlNDdSjOfa3Gj9o-cSEFQ-1
X-Mimecast-MFC-AGG-ID: azlNDdSjOfa3Gj9o-cSEFQ_1798106319
Received: by mail-wm1-f70.google.com with SMTP id
 5b1f17b1804b1-4bc1c59895aso20180785e9.1
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 01:58:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798106319; x=1798711119; darn=nongnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=u4HVjvX1JpxsBII8JW1HIqUp2YaBp84rfVm7uVi+lnY=;
 b=sj8T1XCGPONNHFeQZZd7fAuay/QN4F4r8vtvvt5+GinIP/bkcD9pWQqHMfhUonkZwn
 ZQ1HPPOBBw3nVziVDa9I0fC8KStJuq+uz45aF9rNYAO2rh4KESFnP6HABtp9tCF59Z/1
 uEtW9WVLwplaLnmi3tRufakE+CEfW5PnuDiu3v6s+1J85I4lLmuhHKPaLz8g0D/5+Exb
 Js0axi6wysZAUZk950DjUN7qGPSUrX7D1t4oe7gAWf1XiYMk5eX1g8THuUVp4Ni80wX5
 p9TxErGXSZx7U+DoJ5ppVvVbcpEJpJQFSTXe1Hp7sx2PYMxrZBYtlTmH8rPpVXXWqTmk
 sfQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798106319; x=1798711119;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=u4HVjvX1JpxsBII8JW1HIqUp2YaBp84rfVm7uVi+lnY=;
 b=dTKQIGViDCQGFb9KMR5/9wW5BUIJltEZb0xydR80rRacLBJbFU2aqeDVAe04NUOAM+
 W+q04UazA6zoOFt8Toj/lSxYohg9NSF0KuVlvcu/JsDo9/3SUt13HxqCqFc+iZR75HIL
 RK+OwtAtUDFwNHgALbfZYD6m09cPHxO/dBq0N0yc0Lv3d2vefyUBG6H0g5sN1IbF4QAi
 EXZ15VEcXV35mPN7Fy3ezcjt3udooYo/G+S/uJF2VVJwyqixSwHKRvCo/AKE4impLBeP
 xxjDKYFkYujZOBOs6j7bMdTPUDEUcYd87mFX/CpMsUnPLekKNPzu1wak2pP6zfBVKtO/
 Yx1Q==
X-Gm-Message-State: AB4q+uGBNwpkQTSpMpZL4wF8+jYkJR3SSg02sxc9I3H/3o11Nfvtm2EM
 yr6BBoNdMZZ/8gXQFMKuYWGmtoH2RjQhlyIM075mj+/ecswgeQjcFSEOeFXGnkmvQlnYuwe4K2u
 MAJUYJBQ8qeyyrkTZqkxUxQAKp+ZTsFY8088Xig6ERnCa5azASTdpLI06
X-Gm-Gg: AZFdTZeDZ8LIKXqDTLtiF2LDlKkNRGj89piEpD8Ok/5I2OHRJAdyhEHL4iHaNgl8LIL
 MvKQyfZK2B7NymXW1t10E7UgsLETRj/EWwzuN25E8LoFRi00sx2m0fHvu8NggHKESUwpDjOBgHA
 Gc99YmUZvE5P6aK4bU9k0NVl2RRR+OiJ65dlv/ml7toCzluFEyP+wztBtpJtzDFbnjRQII4nzZk
 DLZRL/DMHA9Wh/zoEBGglsaXdiYFPf02anh0gt9iCN0kcTwTsQHzIrn+FuOX9des+/bJI9+IqWw
 u80PBJxn8aiFIRIJfk2lcZqOUcmTKhGmzw1qwPem5FT1VFMM/PLzb2EvUuwILXh/A5Lb7OS6lOC
 SX3DM/zRoL8+bWcpRc1q3QrvRECD5mnNuE+gdocVMMGSOg2VqigQJGg==
X-Received: by 2002:a05:600c:3ba5:b0:4bd:b4f2:261 with SMTP id
 5b1f17b1804b1-4bdcf8be6e3mr132073335e9.8.1798106318548; 
 Thu, 24 Dec 2026 01:58:38 -0800 (PST)
X-Received: by 2002:a05:600c:3ba5:b0:4bd:b4f2:261 with SMTP id
 5b1f17b1804b1-4bdcf8be6e3mr132072975e9.8.1798106318005; 
 Thu, 24 Dec 2026 01:58:38 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda363559csm291767955e9.0.2026.12.24.01.58.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 01:58:37 -0800 (PST)
Date: Thu, 24 Dec 2026 04:58:35 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Oscar Alejandro =?iso-8859-1?Q?S=E1nchez?= Lucero <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org
Subject: Re: [PATCH v2 3/3] hw/virtio: verify availability when walking
 chained packed descriptors
Message-ID: <20261224045448-mutt-send-email-mst@kernel.org>
References: <20261224-b4-virtio-fixes-v2-0-3ba57d4dc0d0@gmail.com>
 <20261224-b4-virtio-fixes-v2-3-3ba57d4dc0d0@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261224-b4-virtio-fixes-v2-3-3ba57d4dc0d0@gmail.com>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=mst@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -38
X-Spam_score: -3.9
X-Spam_bar: ---
X-Spam_report: (-3.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.106,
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 09:40:27AM +0000, Oscar Alejandro Sánchez Lucero wrote:
> Currently, advancing to the next descriptor in a packed chain wraps the ring
> index without flipping the wrap bit or checking if the target slot is available.

what is  "the target slot is available"? slots are in the descriptor
table, this is not a terminology applicable to packed.

> Because of this, a chain that crosses the end of the ring can consume
> stale descriptors from a previous cycle.

I can't figure if it's another one of "buggy driver breaks device"
things or something real that was observed.


> To fix this, toggle the wrap state on ring wrap and check slot availability
> before reading the next entry, aborting with an error if it is not ready.
> 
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

