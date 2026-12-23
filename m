Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F707606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 18:54:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LyTe7dPr;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=VslAkX/c
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgRTM-0002W0-J2; Wed, 23 Dec 2026 13:54:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xgRTF-0002Rj-Vo
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 13:53:54 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xgRTE-0004ag-3L
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 13:53:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798052030;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=YSOH24EDr37gSi6Xf83ALLyqGEhBBqJf0IKn0thw+So=;
 b=LyTe7dPru6EbtLAMdsGx158xoanmXaHDpnG4+ogl/uw0HxIEE/1TE6PXNj6R+lydJIMAoa
 gaStYH+zo6zWN4OhiHx0yHbMSAR9YcyHQQsCV5zXh0ZGf9c7BPunQF9KiJmfwIk6uK9mqv
 Gw9UuoOxOTaVF9NSjV5jVGitMd5Dnic=
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-386-wi8pEEgxMXiYSdH5_YVyPQ-1; Wed, 23 Dec 2026 18:53:48 +0000
X-MC-Unique: wi8pEEgxMXiYSdH5_YVyPQ-1
X-Mimecast-MFC-AGG-ID: wi8pEEgxMXiYSdH5_YVyPQ_1798052028
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-94b075c37beso494411085a.1
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 10:53:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798052027; x=1798656827; darn=nongnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=YSOH24EDr37gSi6Xf83ALLyqGEhBBqJf0IKn0thw+So=;
 b=VslAkX/cz/SQCi9qyWvZyg2LRj/oX3FrP+E2mv+RvAwHfyduY0ITdvOnQ/Bo1BVxnq
 42I4eJd9q7iDVC/yITpewqvy7c1O6Gan7zS1l5rAaCGd2JxNBJI3gtahVxsKFY6apenK
 MUujoMFx8euQ7MDd4XDWzyZPNQGPDuF8OY80hK6ZYz0ySeJvgttz+i5yt5hmXsBzunH5
 2yNo51TjfBh7VkaruoSJM60CQ2ev8PFwUJsLRJjpR5PE0sA4MuOu/OPvYEXGiGaFDzZt
 tzQHIVAkaNdVJpShjee8Mo3icLRD+Py3rS6/oA34ykm0MTW2kFgjdp/UNvzAp5Y2vfUE
 yU1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798052027; x=1798656827;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=YSOH24EDr37gSi6Xf83ALLyqGEhBBqJf0IKn0thw+So=;
 b=SJtj7RGct3Ms9RO9gjOHRJy7jp1xPUPldDtNCZf08kARuHxSI8JlTrldsuXvVQeKGN
 7stFl7feHd+pv474jmoaHKCI7PJp4Z0HSh7rwnuzho0uIV3hh2W6p5jpZYB16KyeFYFF
 sWUsCXyO0dqq1D6cbw3516+H84bnaOtCPtL8bxycHFc7pn/tIwkxyp6OK/2oTAenzY7V
 Vmt2QsLxlCvhlwYcYv9PvcteDPp5KXAt4q8J04yodPUxtfoMMIfYyOWaVG3Qo1nfj3uI
 Qqah/1OSomGWBfGQ6a31wedJn1Yi2tE98XtzHmEmImf8zNDp45psR+WuP3rjYlTglWX3
 CMmg==
X-Forwarded-Encrypted: i=1;
 AL+hErFexpnqBN7IumxR4ac1xsIaGZW2XQUwu40sXdKXN9yb7gN1mdsUH6cE0CTHiR52YMPuILZddBl4XvfC@nongnu.org
X-Gm-Message-State: AB4q+uGrQgEAD5WaImVZrc+K0WPQqyG3Jea13+TvZBYDp0YwM/AQEfz6
 dfOX1pSe1zPZTK3l14/jIYJwDP9zTjCjKxGL2tfqnF17APwip5r2xkjecNDT0d3sqfh4FdWeI2K
 NSmUSJ7h9A8GJYWkSTvhwgNeH0DsGhLIxe5Zm3sbrM8uNbLJJw70rv26s
X-Gm-Gg: AZFdTZcIxTtY9hXrW7/Hsuyg94NaUsM1gCENtj/RUqEn71tDKVSmKo1sdjfGfQHJiV9
 9N2NRSiTmOVh2itat4b4D5cjCPeHdjkWkYcNry03huWw6FQTFMj/BgO7JvhrDyoSY4H6CW4ueNb
 YwooPIisebNmePm9ic/M9wCofw5qWuA4GekV564EinG63/me0G9yE1+prVN2GHmN0e1JNTVOk5S
 YgF+2PyYf+eCeGcummUibXEuSAaRCCzdUwm1H+7eA3dygQGJy3kmRsJ7OMKdM2yWNcPp+oMNGPE
 7BSk5T+U9R05rRpoNgDFu6WDWzSoGOKhtJDMj7I4Cm/EeYtjubbmMUBJ845s6k4+XkOylXog1S8
 sghOaC3ClwGZRmiKuBk5wcT+epbxigQTJFr8GY+hasZC4dp2uU2VOsKk=
X-Received: by 2002:a05:620a:4c96:b0:94a:9a6f:a9d2 with SMTP id
 af79cd13be357-9562cbada5cmr799703585a.46.1798052027433; 
 Wed, 23 Dec 2026 10:53:47 -0800 (PST)
X-Received: by 2002:a05:620a:4c96:b0:94a:9a6f:a9d2 with SMTP id
 af79cd13be357-9562cbada5cmr799702085a.46.1798052026991; 
 Wed, 23 Dec 2026 10:53:46 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9246ef15dc4sm112661376d6.7.2026.12.23.10.53.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 10:53:46 -0800 (PST)
Date: Wed, 23 Dec 2026 13:53:45 -0500
From: Peter Xu <peterx@redhat.com>
To: =?utf-8?Q?C=C3=A9dric?= Le Goater <clg@kaod.org>
Cc: William Roche <william.roche@oracle.com>,
 "Duan, Zhenzhong" <zhenzhong.duan@intel.com>,
 Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 "pbonzini@redhat.com" <pbonzini@redhat.com>,
 "richard.henderson@linaro.org" <richard.henderson@linaro.org>,
 "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>,
 "david@redhat.com" <david@redhat.com>, Eric Auger <eric.auger@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
 Pierrick Bouvier <pierrick.bouvier@linaro.org>
Subject: Re: [RFC 0/1] Poisoned memory remapping may corrupt an outstanding I/O
Message-ID: <aywYuUrKyVGQzbTI@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261212215858.608765-1-william.roche@oracle.com>
 <856eef30-917e-4b75-8f76-f5871f2bc4de@oss.qualcomm.com>
 <DM6PR11MB4010E8AC96D9DBB1D9BD87FC925F2@DM6PR11MB4010.namprd11.prod.outlook.com>
 <f84ce5df-918d-4c96-a12e-9dcdbf67c800@oracle.com>
 <ayvjkMhuW9AK7lQ3@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <6cbd36fc-0d0a-42c2-b22d-eaede8876296@kaod.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <6cbd36fc-0d0a-42c2-b22d-eaede8876296@kaod.org>
Received-SPF: pass client-ip=170.10.133.124; envelope-from=peterx@redhat.com;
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 07:29:54PM +0100, Cédric Le Goater wrote:
> So we need to walk each VFIO container's sections and do a
> unmap/remap at the right time.
> 
> CPR already has a mechanism that reinstalls VFIO DMA mappings
> without a topology change : vfio_region_remap() calling then
> vfio_container_region_add(remap=true). Could we generalize it
> and call if from an exit phase reset handler ?

Hi Cédric,

What I meant in my previous reply was that we can split the two problems,
where for VFIO we can still keep the poisoned page around.  I hope it means
after the reboot the VM will still have most of the pages available so I
thought it wasn't too bad either?

VFIO problem, at least for now, can be fixed by teaching unpoison code to
start using ram_block_discard_is_disabled().

Even if there's mechanism to replay mappings in VFIO, there's still the
challenge that if we move unpoison to be an exit() reset, then how the
VFIO's reset should order with that.

Thanks,

-- 
Peter Xu

