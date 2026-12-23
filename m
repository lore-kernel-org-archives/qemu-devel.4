Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33269606A333
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 18:13:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cloud.ionos.com header.i=@cloud.ionos.com header.a=rsa-sha256 header.s=google header.b=YZsWK885
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgQpa-0001sj-5p; Wed, 23 Dec 2026 13:12:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dmitrii.omelchenko@ionos.com>)
 id 1xgQpX-0001sa-RP
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 13:12:51 -0500
Received: from mail-lf1-x129.google.com ([2a00:1450:4864:20::129])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dmitrii.omelchenko@ionos.com>)
 id 1xgQpV-00036R-O9
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 13:12:51 -0500
Received: by mail-lf1-x129.google.com with SMTP id
 2adb3069b0e04-5c39d5028deso1214277e87.1
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 10:12:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798049566; cv=none;
 d=google.com; s=arc-20260327;
 b=BRW3SkOWknpOMhDwjJ7utJ42E/in5CqmKf1DZJnL4dtBEXNNyCHUtjTqF0T9/jtqJM
 QyGPe1EY8erQM1CSC56iHnRfllyW+/3i4lbdIN9Fp5tgkEVlVj3/vwm3Jxb5+G4zCU1P
 rp17EFXXC6aA3kAM4tXqjJ1bwnglRgGIOGA1eptEY5HpkwiH9MfHPE0VWZ/KOUVzY0rA
 nL9XfTVA7+f4A0pQ9ttAUH4KaFZNoVQR5MJ2KchhzVG2o12Mi4h5K/HL6PpqxCv+vWVV
 6DvW+UweER2wg6+YPQGAR5q91SWWvAmjqH6j/29ht6IFSckJmWH0c+8JstgW5qoljCzW
 B+ow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=u12oiw2PfFDyy+tX9I87v6xHb6pQBpkJGfakOu4J4DQ=;
 fh=o8H7DHrv6Vwl36JVIKuhhDLgqbGlK0QjJA0dIZ58x/c=;
 b=cnwscoQ14c+YfZ9sueA+Jaix92Gyn1AB9U65QKJU1TkBsZ+yK8YllgN5RRjoBrVMV2
 qsEpEqU+szyAj2Lgj56OuvGvGARJucgWlzPHkLaED7lBNfz6hgAiIVOEiEtXRKE2G/E8
 KgkcNXcwi1p/f/ck6PkMSr7XBBfVJ9BAP30x2Mks4++hAG24zMw2EF2PnUL9OvCzvodO
 8TGDfYgdp9LjjghWz+1UpJI5WQe+xAfsCbx0l/Vd1yL1LkdnXb0SX5IdOsBzJptOo9aI
 uMotjFt8lnQ+gGCYSiiUcSbMK5KPlJNZcrWAXZY7YWtfD2cUEksjyM4RIaKAFEn8SQxd
 UKGA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.ionos.com; s=google; t=1798049566; x=1798654366; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=u12oiw2PfFDyy+tX9I87v6xHb6pQBpkJGfakOu4J4DQ=;
 b=YZsWK885lyIhlvdjz/CVMmeVPs5YnPNQ6x5A7SpRg4us/cEvcfLxk8cX5UoZeMGIaa
 MylSJvp1eKB5Ft03obPe+CyP5DhD46R/KKpTeVILm0XwlrXntHDkkq0PLtjXFJvH/CIF
 MoB5Lzl8tuCJRbULYquXXXMZC7aGPkC5Xq1Q3shTYa60BYgOgiDRF1eCd8suaJNjrosf
 /ByaOqN9Y1J/uioPm7QJeylYkff/DzGyLGFwqZ2iby8B22VHRXFpHXFOn7qj/vvoXwVT
 7f9LWbvU4IX3XdnocBkArdJD1TuowNkDCt1NFwRbW4vexKLOJ+A1lklNJOn/4lKAVQnZ
 H3eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798049566; x=1798654366;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=u12oiw2PfFDyy+tX9I87v6xHb6pQBpkJGfakOu4J4DQ=;
 b=nWhFvGwRCospX51YRBau7OrGFn8dBmPF/hmd55ocq+pt7e6UPzAuLdOmNMxCS6u4pz
 d8TIZjfqaTwpTrBkehaSpC/qRv582EMzvSM+i6BP/pEhIEW0kuxabpK5ZhJvKnjAJ6WM
 l+Qu81o9+kMvq04uqMTjSPTURsHxKF89EBCgVou/6pJ8Cp+kfLHU6kHu7sY7HEm8zaR8
 8FyXCDLTiOhWwQZg8x34tE5Nl1dqAdJnsKRqIt/dv3f2sCllONhAwbj8s3sNoWDsngqI
 PPv5yuCDUlyrgxWqN6zoy0kTjKUq4I7E025aULOCjh2fFPbxUNQq4tmB1217r54lRB88
 YDZA==
X-Forwarded-Encrypted: i=1;
 AL+hErE0kyPCkNP52Jn6c22RgtbIdMQgLRfvwNEhu9RTiYSuWAvi0xDuVL3wEi7QZnY7IQE6aa1AVWd6FoQB@nongnu.org
X-Gm-Message-State: AB4q+uFN+VLdjzxZzGp3JNmZ/Fv1/5MKllpIxL+7qZJqxGW83VQsjChs
 Hp78AEpqDuHC9S49ygtYqRK/6Z8FN9qDo+eKq7/wZVLyTaoIO1mG9WJ6q+nUfG0F8OSre1an8rM
 vYh+sJI0cLhghnrLmky0WB/CbEyu55oiZXjYaAd77zA==
X-Gm-Gg: AZFdTZdjqfAwrEck69JnDkgT0obn4JHqSrQB6yBwF5vi/nbtnULhOh+fn/mVDJnaCZ9
 gamUXCFoTyNa+b1hdrDf0Bubx4FkXje65YCmtx90Wem3A438GrnwaY1xG0JhlrNf30V7WiorHbL
 sRR6IvE+X7YITkQocDrmzNHVwhY1N6KBWE6DyMmR6CWP30w7yDdptwSMZCPQQGUMnteBSH0jVm6
 BHRFYyzEpMumUlgvnzcTPKwL5ssIC4YNX0gArap/xEqy2/A6yFEx5G2mBXUUH35hMAVYK8kB8Kp
 MuxRZBorbYmGT+beVu7PZOe9JaTbp13nT7hkMe3RCoITKQ9cWzd2zGulFv7I1FVjcUFTylR0TBP
 aXcfKjFuNcCrAay5B7qwZmehr+0urOEV/DJogGkO9woGQ8z49B8uswRL/p04=
X-Received: by 2002:ac2:4f0f:0:b0:5c3:9b39:cb4e with SMTP id
 2adb3069b0e04-5c5a3d09cc9mr1670919e87.24.1798049566288; Wed, 23 Dec 2026
 10:12:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261110150247.193208-1-dmitrii.omelchenko@cloud.ionos.com>
 <b4a682c3-ba7b-4c6e-83d1-a72f49d6168a@fujitsu.com>
 <aylUIeyedL964wh6@zhexu-thinkpadt14gen5.rmtcaon.csb>
In-Reply-To: <aylUIeyedL964wh6@zhexu-thinkpadt14gen5.rmtcaon.csb>
From: Dmitrii Omelchenko <dmitrii.omelchenko@cloud.ionos.com>
Date: Wed, 23 Dec 2026 19:12:35 +0100
X-Gm-Features: Aa3M54r-K9_x8r3BQAJB9jQVNpv5VxgLMEg0P1rW3jq-jph86L67CHqS-SJ_Au4
Message-ID: <CAJPSRgqeDHuB=_d8OxO_NO2y0hPp-MOrOYqvVOaM7XNQxv0icw@mail.gmail.com>
Subject: Re: [RFC PATCH RESEND 00/13] migration/rdma: producer/consumer send
 path
To: Peter Xu <peterx@redhat.com>
Cc: "Zhijian Li (Fujitsu)" <lizhijian@fujitsu.com>, 
 Dmitrii Omelchenko <dmitrii.omelchenko@cloud.ionos.com>, 
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>,
 "farosas@suse.de" <farosas@suse.de>, 
 "jinpu.wang@cloud.ionos.com" <jinpu.wang@cloud.ionos.com>, 
 "yanfei.xu@bytedance.com" <yanfei.xu@bytedance.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: permerror client-ip=2a00:1450:4864:20::129;
 envelope-from=dmitrii.omelchenko@ionos.com; helo=mail-lf1-x129.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, T_SPF_PERMERROR=0.01 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Zhijian and Peter,

Zhijian, thank you for your review. I will address your finding in the
next revision of the patch set.

Peter, in this patch set, I did not add any new RDMA hooks; I reused
the existing ones. I would say that the patch set brings the RDMA
migration architecture closer to the multifd implementation.

My long-term goal is to achieve multipath RDMA migration. It might be
possible to reuse the multifd logic, or at least to rely on the
existing multifd hooks, but I have not investigated that possibility
in enough detail yet.

Regards,
Dmitrii


On Mon, Dec 21, 2026 at 5:30=E2=80=AFPM Peter Xu <peterx@redhat.com> wrote:
>
> On Wed, Nov 11, 2026 at 03:46:45AM +0000, Zhijian Li (Fujitsu) wrote:
> > Dmitrii,
> >
> >
> > With the help of GPT-5.6 Luna, I have reviewed this series.
> >
> >
> > Overall, this is a well-motivated and useful series.
> >
> > The producer/consumer split addresses a real limitation in the current =
RDMA
> > migration path: dirty-page scanning, RDMA posting, registration, and
> > completion polling are currently serialized in the migration thread. Mo=
ving
> > QP ownership and CQ processing to a dedicated consumer thread should al=
low
> > dirty-page scanning and RDMA transmission to overlap.
> >
> > The wire protocol compatibility is also handled appropriately. In
> > particular, batched registration is capability-negotiated, and the sour=
ce
> > falls back to one registration request per chunk when communicating wit=
h an
> > older destination. The ring barriers preserve ordering for RAM-round fl=
ushes,
> > control-channel messages, registration stops, and final cleanup.
> >
> > I tested the complete series on its declared base. The QEMU build and
> > git diff --check passed, and both existing RDMA precopy tests passed:
> >
> >    /x86_64/migration/precopy/rdma/plain
> >    /x86_64/migration/precopy/rdma/plain/ipv6
> >
> > I also locally exercised injected errors during the migration.
> > The source QEMU remained QMP-responsive after injected migration failur=
es,
> > and the migration failure and cancellation paths completed as expected.
> >
> > - consumer write failure;
> > - registration failure;
> > - producer backpressure with a full ring;
> > - cancellation while a barrier was delayed;
> > - repeated error/cleanup iterations;
> > - ring and barrier sequence counters crossing UINT_MAX.
> >
> > The overall design and performance motivation look good to me.
> >
> > For the whole series
> >
> > Acked-by: Li Zhijian <lizhijian@fujitsu.com>
> >
> > However, with the help of GPT-5.6 Luna, I found one concurrency issue i=
n
> > patch 4/13 that should be addressed before the series is merged. Other =
than
> > that, the series is definitely moving in the right direction.
>
> Thanks for taking a look, Zhijian. Two very high level questions I have.
>
> Firstly, RDMA migration is odd fixes only, this one isn't fix and obvious=
ly
> not odd either.  I want to understand if we should update this entry at
> some point.
>
> Second question, especially if answer to previous question is yes: what i=
s
> the relationship between this work and multifd?  AFAIU, it solves similar
> problem that multifd solves.  I apologize if my understanding isn't
> accurate; I didn't really read into it.
>
> RDMA migration already splits some code path out of the migration core ma=
ny
> ways; we kept those hooks only for RDMA.  Are we going to do more in the
> future, so that RDMA forks more things, and QEMU maintains two pieces of
> more things?
>
> Thanks,
>
> --
> Peter Xu



--=20

Dmitrii Omelchenko

Staff Software Engineer (P0354)
Compute Platform Development Cloud

IONOS Cloud GmbH | Revaler Str. 28-31 | 10245 Berlin | Germany
E-Mail: dmitrii.omelchenko@cloud.ionos.com | Web: cloud.ionos.de

General information about the company can be found here.

A member of the IONOS Group

