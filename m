Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F112606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 09:43:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UEYovKtL;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=qe3XKGOy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgIsO-0000bn-CB; Wed, 23 Dec 2026 04:43:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xgIsH-0000Zg-Ub
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 04:43:11 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xgIsG-0004Ks-95
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 04:43:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798018987;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=G7jJmlcqMuJyttl5bNukgwOEYioWrhj5+6TSoTV8TZU=;
 b=UEYovKtLNtts5T/KPCA1okUxgVqBNlRjCtRjMQTyUY4zoR4BdG0ATge+kIMifFfKTB/BTD
 ZY5qA2+1lj6iVBw6IcbfG1MKUA88IJCbSRQXAIYsWIsVOXsYJAmIPvPF2IpCGeMGSXpLTG
 HtVeu/XFxcMMKD1nfN9GpZP2oY8IwNE=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-592-XY976LEzP-6Tf6bLaqpyqA-1; Wed, 23 Dec 2026 09:43:06 +0000
X-MC-Unique: XY976LEzP-6Tf6bLaqpyqA-1
X-Mimecast-MFC-AGG-ID: XY976LEzP-6Tf6bLaqpyqA_1798018985
Received: by mail-wr1-f70.google.com with SMTP id
 ffacd0b85a97d-4efa6a4bd2dso909819f8f.3
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 01:43:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798018985; x=1798623785; darn=nongnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=G7jJmlcqMuJyttl5bNukgwOEYioWrhj5+6TSoTV8TZU=;
 b=qe3XKGOyHw0YKDnnjFBEZ8YWvjLm7WgdDapF71LK/U3AU/ejqIMvENFtcSrtKO9UwO
 ELAt0slGASnaClmpqd3u9fujScCTH97qe3ULSSIc95/hNKfXXYA2b4FK6lmtZloD+Ppx
 x3/LbujZTDZefI/PeN24XvoaL7eOTirwqOlCsNH8qci6TWZuMJ7ed0xDL5297+FA98lW
 2WaVdUMR8YXDC1QATrw8XpHfSadCp+r8TO6aNJo4HZbqGK2uJffBnjq57NROuFEfAX/h
 QTPpthmjzKi8N92A/VC7KaleZgB6FYXgLOgACTGgteR6AIAxf7U7amnrp6fTfTb1dv4O
 AJaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798018985; x=1798623785;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=G7jJmlcqMuJyttl5bNukgwOEYioWrhj5+6TSoTV8TZU=;
 b=ypZfAFQTFY7b04vr9k3+Tc23iaJfCah5B+Vd0Oq2aUSuGOC3qpPJeQZqvzETx4ydNp
 YWdjk1cqUXGeTq7Ea636TJS+7EyoiwE3d3HycxiZFLReLP1lNNrimPj9zrNRpmpRq2tc
 bDmbSTU79S+vdpTwnZqJavY7HKAc8MhUitKmkusSHxiO1G1nn1RPcefCixaTaHe22mJt
 0vqWbQ4o1+f6uS/OquSBydp4hrY+M0lGwrBydAhTki+jRSDlWBC1iE9BxOP/TykiTYrg
 p3XG62pLKuyX6kg2nKlAbkUfHbXRiUkw+1fRviqjhD+NJHhP5wGfOIYaTHRtOjcxuhI6
 EnLA==
X-Gm-Message-State: AB4q+uE9nJ2Qxuu1KU164MROWgfL/SL45jwPj7+CjhW/lSxAMizsYgFL
 yF6Mm328NIDJBi+X2aBuox/bslZZsh9/WKSwEmxq8iw2gqgE7IXEZgEWXEy4ScopbnoO+tU7Z+O
 aBITWuXPLIGU/EyRfxjjj/EgAaBiY0bwUzUPt9VAYBZhs7qdAmEAHee7MVD1NweCZ
X-Gm-Gg: AZFdTZd7OchYx0AeBPns7sBSoXKy2zmeD4CbgVGWM6s7Ea8JYSsdHtmNtJ9422RnVu6
 YGHFaWnBar2Q0Ve9w8Tm8T/g2whYQFEkxtxxi7muAx2g/PqLVCqPXNfKmKEduHxBuikyUfXAE17
 BGMccJZMEzxivl3Hu6RXIh8seZFsHHa+Z7aKG8GOQOUZ+1f10J3fpztAawp3kOESSwWlEn0RFUj
 sP5IlzeJ/dJZhoWN+s88UZZN+1tIZkqZKayuoDv+bNZnTIJ0ZQkyxtptPmoxaUf7C52JOARYIUc
 GrvmzeBIejaOfGD3JvII3UMu8lnxVfrAajjpgq/jouIYeMco5lmFpV8hu/jXl5FJRAkWMZlyymm
 aSHsksmj006VFQ4AxhNoJgMGRciMInV84StWVz5oVUsgBive3yNZrNg==
X-Received: by 2002:a5d:584b:0:b0:4ef:a35b:8b5e with SMTP id
 ffacd0b85a97d-4effe8b9662mr9697096f8f.42.1798018984684; 
 Wed, 23 Dec 2026 01:43:04 -0800 (PST)
X-Received: by 2002:a5d:584b:0:b0:4ef:a35b:8b5e with SMTP id
 ffacd0b85a97d-4effe8b9662mr9697024f8f.42.1798018984018; 
 Wed, 23 Dec 2026 01:43:04 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee1cceeb6sm28321506f8f.49.2026.12.23.01.43.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 01:43:03 -0800 (PST)
Date: Wed, 23 Dec 2026 04:43:01 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Oscar Alejandro =?iso-8859-1?Q?S=E1nchez?= Lucero <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org
Subject: Re: [PATCH 0/3] hw/virtio: packed virtqueue conformance fixes
Message-ID: <20261223044151-mutt-send-email-mst@kernel.org>
References: <20261223-b4-virtio-fixes-v1-0-f488396448fa@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261223-b4-virtio-fixes-v1-0-f488396448fa@gmail.com>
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

On Wed, Dec 23, 2026 at 07:36:22AM +0000, Oscar Alejandro Sánchez Lucero wrote:
> This series addreses three OASIS VirtIO v1.2 section 2.8 specification
> conformance issues in packed virtqueue notification and descriptor
> validation:
> 
> 1/3 Validate VIRTIO_RING_F_EVENT_IDX negotiation and reject invalid/reserved
>     event suppression flags in virtio_packed_should_notify().
> 
> 2/3 Reject combined F_INDIRECT | F_NEXT flags and nested F_INDIRECT
>     entries in packed VQs.
> 
> 3/3 Track the wrap counter across ring wrap and verify descriptor
>     availability via is_desc_avail() when traversing direct descriptor
>     chains in virtqueue_packed_read_next_desc().

Thanks for the fixes!
The commit log descriptions needs some work though, better
documenting motivation and the issue.

See comments on individual patches.

Thanks!


> A note: While the linked issue also mentions enforcing indirect table size <=
>  vq->vring.num, that check is intentionally omitted here to stay consistent
> with virtqueue_split_pop() and avoid breaking existing drivers that use
> indirect tables larger than the queue size.
> 
> Buglink: https://gitlab.com/qemu-project/qemu/-/work_items/5234
> Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
> ---
> Oscar Alejandro Sánchez Lucero (3):
>       hw/virtio: validate EVENT_IDX and flags in virtio_packed_should_notify
>       hw/virtio: validate indirect descriptor flags in packed VQ
>       hw/virtio: check descriptor availability in packed chain traversal
> 
>  hw/virtio/virtio.c | 60 +++++++++++++++++++++++++++++++++++++++++++++++++++---
>  1 file changed, 57 insertions(+), 3 deletions(-)
> ---
> base-commit: 096b0687e608d8b29fb16768af27c46bb4a44da1
> change-id: 20261223-b4-virtio-fixes-e5ebcc912a3d
> 
> Best regards,
> --  
> Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
> 

