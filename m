Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BF52606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 18:34:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iQP69aVt;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=tRELzT98
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgRA2-0005yL-JM; Wed, 23 Dec 2026 13:34:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xgR9p-0005vZ-Um
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 13:33:58 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xgR9k-0002KH-KT
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 13:33:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798050806;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=jFNAJgnJQcWuvAQ4rAXuJYFnpnae1oQJ9szPpsi/XXs=;
 b=iQP69aVtQkrJicmj5r/udOmZMf2BPdEi/p5aN2fQ7/gIbUM9U7H7rTyMF2iHTRDVrtyH/N
 5GZ9MsWiDpLMIpVdH3ZyKnrcNNWQyqunw9sGrXmVMTcmsgl+7aMuyFyac3RqDQC/q2/yVr
 dZI+EIVGs3riIj0479HnWclp0P9Pr6Q=
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-617-4jxvxYpGPMOswNm1igqsFQ-1; Wed, 23 Dec 2026 18:33:23 +0000
X-MC-Unique: 4jxvxYpGPMOswNm1igqsFQ-1
X-Mimecast-MFC-AGG-ID: 4jxvxYpGPMOswNm1igqsFQ_1798050803
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-92499e7d218so35646816d6.2
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 10:33:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798050803; x=1798655603; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=jFNAJgnJQcWuvAQ4rAXuJYFnpnae1oQJ9szPpsi/XXs=;
 b=tRELzT98gFmqjrMFC+JYDF3/EipdCEEFkxZYKq55ItqhT0iN7BlFqpV97bPFvbrInw
 kVnwXOXP0leSUPIQNOyeavbOZvhw+Iv6Ur947oUi3PMwDqh3iDKFHThxaKy7zCB7FtCG
 r98XNiaiIYUXCgTwmQ+qlukY07UMjRjKDHooJwvWOT/wC8qH6n1wbK6algGxYfEi4P+j
 yEyTjsM/F+rLw2pHrzX1rYRvKTeTy5M8Kj+bEUFCJoRQ+1ud7muCs98tV/tcCLfW4Ggc
 xhzKwGB2d8gZwbrA+1sQYZXQjlDgV1USf8WdkF/FmZgFclZzSSa+GPA6DZK1rjZ/M9Zi
 yn1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798050803; x=1798655603;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jFNAJgnJQcWuvAQ4rAXuJYFnpnae1oQJ9szPpsi/XXs=;
 b=bPtPYtj+Xl1p0W0uTkVMG76jkMhaXFMANFP5DgOuXIPfYL/GxJmSu2qjF7r7yDnQ4u
 ZewY6sFT6cFUEvlyLKfWJgI9/xraAfGWMll13oSdhBrbcVtvDPfGKCSXtaJ391IYKlZG
 lThejgfvsm6GLLDd+uqY2AIsIh5INmB4GLtOa/zMsxFpZdiK3YzYrjimYcAKyW5eK8O2
 PHrLTvEj9tjBkOPYeJmUb/C9CZ+/l+b1SSOZZDIcQQE/jfWN9mglDUQ57pgX01THlTEH
 lWiowZ0tn1t4iauBvDxUBOYDNYEWAW0OnagzWvvc+jSceQYe8aRX7HukokyrmInxsnhK
 gBIA==
X-Forwarded-Encrypted: i=1;
 AL+hErHbOaPpau0yxHUENuttkeSAULdgJ1xwWT8pjjDCfPy+uZ5JzS9R0jdC/rnVXUl/dt8ybEuZKzdTY0OI@nongnu.org
X-Gm-Message-State: AB4q+uF6eJAm5CF2h5oSAnIM+ZFMf+u03q5ZmszRhtw9iRzVKvnadTl0
 DliJIRSKLZbCWCilfADetjvswTM5wpHzYEw1WOBaqWsriYhRO7YBncjxHgsqJCMIhfx8CrgiztG
 1865IYfhbRzaDdO7g2uXR9GLyUCOR3L02/FiMXnQDBvNclqfQPmJYBJTh
X-Gm-Gg: AZFdTZcS4fGSPL1kqb4GTi4e8sIGhKwAbNllh8yn7sIu72FzjuBv7DkCl+ACYDcaiCm
 q7EgCO3rxhHEgbioAKAh4we/5LBRqN4ET9fPiqnUdDIttB2zMY37nLMLqHto0CBE50rZk1xdJ1C
 d/i1n5zNKjg+gOkmGf63OdNQqPlA6M0l7/3Nx3wx4mREvyXqMlVd4ERqEriaVqYpvP9FlOs/igS
 CXusSdQZDrqOBDwpaqVyZ7mAneZYRjzY4AV7QqNDbC0d45ydcmJdIXWEWV94//AMBqW/8o40lsV
 S0uyEtWYi35JHxwIScGRK0KaIWede5lEEX017yaXE50pF/QxakpVPnSls8NV+K97xT05jlN8rY5
 SJsDb8XEtt+IcRpWHwZilkdaSe0JUPAdNh2c2EUN5QZysVlP2qhbfSOw=
X-Received: by 2002:a05:6214:3117:b0:924:3ced:f3b5 with SMTP id
 6a1803df08f44-9249fb6d516mr119369436d6.8.1798050803249; 
 Wed, 23 Dec 2026 10:33:23 -0800 (PST)
X-Received: by 2002:a05:6214:3117:b0:924:3ced:f3b5 with SMTP id
 6a1803df08f44-9249fb6d516mr119368736d6.8.1798050802680; 
 Wed, 23 Dec 2026 10:33:22 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9246ef15dc4sm112252876d6.7.2026.12.23.10.33.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 10:33:22 -0800 (PST)
Date: Wed, 23 Dec 2026 13:33:21 -0500
From: Peter Xu <peterx@redhat.com>
To: Dmitrii Omelchenko <dmitrii.omelchenko@cloud.ionos.com>
Cc: "Zhijian Li (Fujitsu)" <lizhijian@fujitsu.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>,
 "farosas@suse.de" <farosas@suse.de>,
 "jinpu.wang@cloud.ionos.com" <jinpu.wang@cloud.ionos.com>,
 "yanfei.xu@bytedance.com" <yanfei.xu@bytedance.com>
Subject: Re: [RFC PATCH RESEND 00/13] migration/rdma: producer/consumer send
 path
Message-ID: <aywT8fxZZPl0BxMN@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261110150247.193208-1-dmitrii.omelchenko@cloud.ionos.com>
 <b4a682c3-ba7b-4c6e-83d1-a72f49d6168a@fujitsu.com>
 <aylUIeyedL964wh6@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <CAJPSRgqeDHuB=_d8OxO_NO2y0hPp-MOrOYqvVOaM7XNQxv0icw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CAJPSRgqeDHuB=_d8OxO_NO2y0hPp-MOrOYqvVOaM7XNQxv0icw@mail.gmail.com>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=peterx@redhat.com;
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 07:12:35PM +0100, Dmitrii Omelchenko wrote:
> Hi Zhijian and Peter,

Hi, Dmitrii,

> 
> Zhijian, thank you for your review. I will address your finding in the
> next revision of the patch set.
> 
> Peter, in this patch set, I did not add any new RDMA hooks; I reused
> the existing ones. I would say that the patch set brings the RDMA
> migration architecture closer to the multifd implementation.
> 
> My long-term goal is to achieve multipath RDMA migration. It might be
> possible to reuse the multifd logic, or at least to rely on the
> existing multifd hooks, but I have not investigated that possibility
> in enough detail yet.

Yes, please do the investigation.

My previous question was not about new hooks added into it, but about the
fact that rdma starts to re-impl some of the IO features that non-rdma
already has.

So indeed it's less of a concern intruding non-rdma code, however QEMU repo
in general takes some unnecessary maint burden solving the same problem
more than once.

Also, please discuss if an status update for rdma migration is needed,
currently odd-fixes, as I mentioned.  I wonder if Jack would have time
dedicated working with upstream rdma together with Zhijian - that's based
on I recall I requested Zhijian before and I don't think he has enough
time.

Thanks,

-- 
Peter Xu

