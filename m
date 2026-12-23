Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0CE5606A333
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 09:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=C0+4Hur/;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=SQo5f/LV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgIpH-0004FQ-Jr; Wed, 23 Dec 2026 04:40:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xgIpC-0004Aw-Rk
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 04:39:59 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xgIpB-0001KB-80
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 04:39:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798018796;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=DkFvFP6QloLk7Pgb+kLT6pOH0m7+0ddP3swFeJzviPo=;
 b=C0+4Hur/4Hc7GnnWmbwCb3ihSTt5AinM0bHGdeHgT54KU5jYTWGCI99+gL2ssLCmMewTKD
 HnElh+ARDN45/Qj2+AHVHONCI2u6+NJc3lufQlIC63NJ+BAhi+ocjl++F3lRU0C+CWjr3J
 Lh49G4jnM7hXfRE2LBpH7sm3bzpHORo=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-222-DQ7m1j1MOd2ATXICqdnzDg-1; Wed, 23 Dec 2026 09:39:54 +0000
X-MC-Unique: DQ7m1j1MOd2ATXICqdnzDg-1
X-Mimecast-MFC-AGG-ID: DQ7m1j1MOd2ATXICqdnzDg_1798018793
Received: by mail-wm1-f71.google.com with SMTP id
 5b1f17b1804b1-4a0284121c6so23441775e9.3
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 01:39:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798018793; x=1798623593; darn=nongnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=DkFvFP6QloLk7Pgb+kLT6pOH0m7+0ddP3swFeJzviPo=;
 b=SQo5f/LVokUSOguR9ecIVuBMwymKpkWpK8pJlalwDyqlUXoIijlJxmTZ22Tgd4UEaf
 ntWAT5Q5F4QB7AVGARYhTbt1yEAzCLLFKMitriFPyB4mYmbl/2pGEGKEbVrtGd8Z+LlB
 tMkN9dQ7rwb9GwGEHFtDkpxr7FPrGA/Bge4COuU1nBt3nCoOeCaue5aH+FhCkudZhks5
 v408X5+J6cJZZedgLtEafTHzPBleq5EhFmltFD1oLLoL3Uk3v38vt6kUIJu8HdIEK1F9
 bdjllOuO5GcQZ3NglIytbVXDuGMQ7X6KrXh7hw0kbnfFxmG1ZVcVCgf36vSg5lgnyR8+
 70hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798018793; x=1798623593;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=DkFvFP6QloLk7Pgb+kLT6pOH0m7+0ddP3swFeJzviPo=;
 b=TMFM95b66ypb5Kbcu7DYdNka2TV6PJ9U29Nf6JDSMY6Ac1wbkRK66w2ptZya42vt9e
 DfgCLI/BzV8xAULfjwAZWfr5G3NwC2ahQV+VIzUl4MsJklLH6Y+vb2Y6r4l7zerYyK48
 AfjGGwVrY6WoGtAUZ9HLTSzTWAp5Q6MHZ5CHblBP3Tud/mTQ5T5J6wKqqs2PLqvYuyps
 d996qHc7rMx36FsBlI9auKldbQgxCFMYY+DXaBGDauQ/ZPknQcHBWzm1O5maVtgKTyox
 h5jwCu+nyCVhIiZiECV5WK+gKhCLEjaPVI3JHhFxwGWy8xSfNsC9RXb3KmII/JBo6nng
 NV0A==
X-Gm-Message-State: AB4q+uHlTGvfSrYW7v462jJTHJsCGlwojrMUsZEWx/t3An6C0PXE8c8+
 BnEiA0HLrltwJr++htz2UWsM0LjJstG/pJnk4NAZxbVDrZ6Mu67gYEqdBW4iZLj9ybV4s7r8nQv
 TyNlD3KiFad7Z5/SeIBiYo8xsCgOmMEy5kqVJo2GC3owLEkYg5JsdQDf9
X-Gm-Gg: AZFdTZd895c4V7MGM5sHjQiyCNl1K0vjObgTRFUb1LZ8eUJ7Vjg1gRq/c5NwiZgofSK
 Ns1mi9KXA3SwuEuLz8Px6PBZI8Y6E4F/8D3A/Su2Zf4qTSKuxNYGPJErhGYh80VXlPXX2NHqhHd
 gGMr/xGbVJpFntXq7IGk+CIaOqDhGt7BDirsSqrtgkdcxhyLYDUQKQ9i3OhhEgqRlBQ+rD0SZzt
 bkemowRovvg3bINQPNh0OiI0AH6Q8anyAWyZ3TvfHDCUNmoCqrw0D7tf7VTEZYNQA8hYwCvz0wC
 D4bg8cdpdNhpHMSX83XG3uA+Ta1SiKzH7zVQAuf7zu+GkRefjJweMUMkJsferkDY8gCuMUg16WI
 rPg8/KgSLDLBtWC7HUtROGcG6dhGWPUQBlkQgEi7/3yvCDzijQIklNg==
X-Received: by 2002:a05:600c:3e85:b0:4bd:86e1:712c with SMTP id
 5b1f17b1804b1-4bdcf8dc30bmr86647865e9.27.1798018793065; 
 Wed, 23 Dec 2026 01:39:53 -0800 (PST)
X-Received: by 2002:a05:600c:3e85:b0:4bd:86e1:712c with SMTP id
 5b1f17b1804b1-4bdcf8dc30bmr86647315e9.27.1798018792418; 
 Wed, 23 Dec 2026 01:39:52 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f01653ea71sm10156946f8f.13.2026.12.23.01.39.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 01:39:51 -0800 (PST)
Date: Wed, 23 Dec 2026 04:39:49 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Oscar Alejandro =?iso-8859-1?Q?S=E1nchez?= Lucero <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org
Subject: Re: [PATCH 2/3] hw/virtio: validate indirect descriptor flags in
 packed VQ
Message-ID: <20261223043940-mutt-send-email-mst@kernel.org>
References: <20261223-b4-virtio-fixes-v1-0-f488396448fa@gmail.com>
 <20261223-b4-virtio-fixes-v1-2-f488396448fa@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261223-b4-virtio-fixes-v1-2-f488396448fa@gmail.com>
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

On Wed, Dec 23, 2026 at 07:36:24AM +0000, Oscar Alejandro Sánchez Lucero wrote:
> Per OASIS VirtIO v1.2 section 2.8.7, a driver MUST NOT set both
> VIRTQ_DESC_F_INDIRECT and VIRTQ_DESC_F_NEXT in flags, and indirect
> descriptor table entries MUST NOT set VIRTQ_DESC_F_INDIRECT.
> 
> Reject outer descriptors combining VRING_DESC_F_INDIRECT with
> VRING_DESC_F_NEXT, as well as nested VRING_DESC_F_INDIRECT entries inside
> an indirect table, in both virtqueue_packed_get_avail_bytes() and
> virtqueue_packed_pop().
> 
> Buglink: https://gitlab.com/qemu-project/qemu/-/work_items/5234
> Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>

neither is this a confirmance issue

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

