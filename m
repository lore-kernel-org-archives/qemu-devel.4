Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2563E606A334
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 15:38:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SUt67ntX;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=igFNO88i
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg1wP-0003Zg-5R; Tue, 22 Dec 2026 10:38:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xg1wN-0003ZP-1x
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 10:38:15 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xg1wL-0003cZ-BN
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 10:38:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797953892;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=6T9IY2VxcRSlakmH9641KqS+enXpQPuyc2lNDfjn+KM=;
 b=SUt67ntXH/qG5R17yKWiYEmGr3V+NP/wzzjGLdRp29cx/OKMZnRhgvQEe9muo33uFjggod
 ABMPKIeMPlDuWEJ3RxApvAEXPjIZGuep5K8MjmC0ciAKKG0Z+bCNZf70MOMntlnuLOb7IQ
 mVvk+jvy4/BdXD0mUEtTyGCEooUHED8=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-342-w6jmCwkRPWqFzmGVoKSujw-1; Tue, 22 Dec 2026 15:38:10 +0000
X-MC-Unique: w6jmCwkRPWqFzmGVoKSujw-1
X-Mimecast-MFC-AGG-ID: w6jmCwkRPWqFzmGVoKSujw_1797953889
Received: by mail-wr1-f69.google.com with SMTP id
 ffacd0b85a97d-4eb608d72e0so572149f8f.2
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 07:38:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797953889; x=1798558689; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=6T9IY2VxcRSlakmH9641KqS+enXpQPuyc2lNDfjn+KM=;
 b=igFNO88iYZs0QUste7q/QIexHaj0TVu9u/fB5v7T3jCYUxb1KERE4HgY4bqCm/GqaT
 xLk/GS2fRER+k+BLsW4EO1OJuz0zz4jP1YmJ3YeX1tZ41w87oP+my71MdXJYg53O2XFu
 Y9dmgi9H5Or9IOTWwLJrCMQ2rq+SM/6RdpvXrS3l0ENi+f/eh3iYw9ymx9CvXtRXa5vY
 Icx39N09LBxcnUEDh9K0vBtprq9A61V4JsTNcFXnICrmRK+oBrj7HgA0JH+C5HL0Ad1p
 WCtd4m5hSqYkSyZ+MglJD6OuUMRkYXRdu17SAERwPMO3ZEI7wsGhBEPvJg8FV+XoTckW
 hewg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797953889; x=1798558689;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=6T9IY2VxcRSlakmH9641KqS+enXpQPuyc2lNDfjn+KM=;
 b=c5dyfCtlPmEDm0Ag39ZivU585h5mD8jOkadXaSMwvNOWQa5l0rcLDBB6EtxYWyYDRZ
 8hV8ajbDnM7/VKmMAQC5FAceCkc9NY5gVHoc+aY0NgjRYNH+6iM5T/pYBZli8SJ34XyB
 c4e0S/giYC6lpZrEIts9762EwbO5ngiqszCSqDkg4MdIAjfbQsujCukqUxsbkHStt1xT
 EXiD1bZssk3pilvrmgwoaqOiJoFXqF1vAaZLzDkWfCS4GpinHg52j7tonm82O4RvV96m
 NzmKvGwINwYPbmW2ni7kprHRFKGdjGd1r62RE+AxMuEl1FcmVtz7PPbs+HGPHsxNXGAO
 ur3Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHC5O5B93uAz/nFhc+/opb83IcKKffCYDwyF0E00yYCKK5CNHypybXbYZryQgaz4KzmP53/09J05IZw@nongnu.org
X-Gm-Message-State: AB4q+uGwUpBfPA39NfRW6AERfCklbjQsvuu+VBdqQ98j/OJGwEWEFd/l
 WPrP6a523FXafgUaIz818HMHCl/84FP4a9bvD8Oeu9HYusZHhcFTjQq0PvFdnQD4qPVQBXhXQVp
 TqOmopJN1Otuws5PTpvFfCWxtyZNUYuTEIjfqXIGNbLp/6VDCAIxdgupj
X-Gm-Gg: AZFdTZcUi/2WppbfkTkuq37egOa/g8/c40t6x8BrjxCrjlXffhIrWnHcnifyIg684L3
 pY+57MdOL+AV85lExMi3+mmYJgMEEEcH37MtJ2iYUJ/y8+vfR+YLMz34gC9OOqvc62bqKo7xf/M
 z/nCK6WRcCAXLwhgXX1ooxlHZvHS6W9EH9uX1m3+UmrIKTXCzVfVVElmYn76XxSt69ngsMnAIVl
 xjJF9PfqtvYF5A1IJv5yBKjvcrEsurzUpSGSiU5apD+wDncGQSPZ9xzSRbFuCRX74Q1jNHRALQC
 WCtLiIk+OPgXLOInYiFks6peQHgIHnCRJRzZZ4pEx1jIXIMy5NRpQR84+fNRtK1BzVBWkv2Sd88
 pnotZn8wLq1L9V5zKp0Rxts3Z9lSJ77Ufp4XHuPxyF11dsjxo/hO2KsKbRbwhwEiKh1XJHg5oqZ
 5EVan/6WBaItsTan+chHK9nuSxFw==
X-Received: by 2002:a05:6000:1789:b0:4ef:a68a:49fb with SMTP id
 ffacd0b85a97d-4effe8b8cc1mr5171179f8f.36.1797953888898; 
 Tue, 22 Dec 2026 07:38:08 -0800 (PST)
X-Received: by 2002:a05:6000:1789:b0:4ef:a68a:49fb with SMTP id
 ffacd0b85a97d-4effe8b8cc1mr5171140f8f.36.1797953888562; 
 Tue, 22 Dec 2026 07:38:08 -0800 (PST)
Received: from ?IPV6:2001:861:3f15:4310:2072:4859:bb20:939e?
 ([2001:861:3f15:4310:2072:4859:bb20:939e])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff5baad8fsm8818427f8f.34.2026.12.22.07.38.07
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 07:38:08 -0800 (PST)
Message-ID: <b3d88891-02f5-42f8-9669-edbb6d625dcc@redhat.com>
Date: Tue, 22 Dec 2026 16:38:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 1/2] vfio: Export vfio_region_unmap() helper
To: Narayana Murty N <nnmlinux@linux.ibm.com>, qemu-devel@nongnu.org,
 qemu-ppc@nongnu.org, sbhat@linux.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, adityag@linux.ibm.com, npiggin@gmail.com,
 harshpb@linux.ibm.com, alex@shazbot.org
Cc: amachhiw@linux.ibm.com, hbathini@linux.ibm.com, shivangu@linux.ibm.com,
 anushree.mathur@linux.ibm.com
References: <20261222111852.22209-1-nnmlinux@linux.ibm.com>
 <20261222111852.22209-2-nnmlinux@linux.ibm.com>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>
Content-Language: en-US, fr
Autocrypt: addr=clg@redhat.com; keydata=
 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
 uVKe8BVz4atMOoktmt0GWTOC8P4=
In-Reply-To: <20261222111852.22209-2-nnmlinux@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=clg@redhat.com;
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/22/26 12:18, Narayana Murty N wrote:
> Some platform recovery workflows (such as sPAPR EEH) need to release
> mmap-backed MemoryRegions and their underlying host mappings when a
> device enters an error state or undergoes reset.
> 
> Add a reusable vfio_region_unmap() helper to tear down the mmap
> subregions of a VFIORegion and clear the mmap pointers, leaving the
> parent VFIO MemoryRegion available for slow-path read/write operations.
> 
> Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>
> ---
>   hw/vfio/region.c      | 15 +++++++++++++++
>   hw/vfio/vfio-region.h |  1 +
>   2 files changed, 16 insertions(+)
> 
> diff --git a/hw/vfio/region.c b/hw/vfio/region.c
> index 8de26f3d9b..3832984668 100644
> --- a/hw/vfio/region.c
> +++ b/hw/vfio/region.c
> @@ -536,6 +536,21 @@ void vfio_region_finalize(VFIORegion *region)
>       region->nr = 0;
>   }
>   
> +void vfio_region_unmap(VFIORegion *region)
> +{
> +    int i;
> +
> +    if (!region->mem) {
> +        return;
> +    }
> +
> +    for (i = 0; i < region->nr_mmaps; i++) {
> +        if (region->mmaps[i].mmap) {
> +            vfio_subregion_unmap(region, i);
> +        }
> +    }
> +}
> +
>   void vfio_region_mmaps_set_enabled(VFIORegion *region, bool enabled)
>   {
>       int i;
> diff --git a/hw/vfio/vfio-region.h b/hw/vfio/vfio-region.h
> index abcfbacfff..8705c41c68 100644
> --- a/hw/vfio/vfio-region.h
> +++ b/hw/vfio/vfio-region.h
> @@ -42,6 +42,7 @@ uint64_t vfio_region_read(void *opaque,
>   int vfio_region_setup(Object *obj, VFIODevice *vbasedev, VFIORegion *region,
>                         int index, const char *name, Error **errp);
>   int vfio_region_mmap(VFIORegion *region);
> +void vfio_region_unmap(VFIORegion *region);
>   void vfio_region_mmaps_set_enabled(VFIORegion *region, bool enabled);
>   void vfio_region_exit(VFIORegion *region);
>   void vfio_region_finalize(VFIORegion *region);

Reviewed-by: Cédric Le Goater <clg@redhat.com>

Thanks,

C.


