Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98DBA606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 21:32:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dtdM+qvc;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=OO3XK2/V
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgqPs-0007Gk-JP; Thu, 24 Dec 2026 16:32:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xgqPq-0007GL-TX
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 16:32:02 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xgqPp-00063N-1H
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 16:32:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798147919;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=ohAtYJlhyOyWeerV+W4o2HVDC2lwV2htsqS5zUpf9fc=;
 b=dtdM+qvcYpEbtCNx4ViAy9gjC1DMoKXb8kBsZb1YsTXBD7m7R2ruealRX29UmtoIbmbTxQ
 HCu9GzFL7H7wjV2maMsvm2deIUJjiFgC1jDaYcfU/B+USss8vvwU8/VbJb0ufQgApZ2IjE
 J8Bo+RxHEGd/DZJ8ArMjzH29hSQsA+s=
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-685-IyLSVwuGOEiu_6KAokdpYQ-1; Thu, 24 Dec 2026 21:31:57 +0000
X-MC-Unique: IyLSVwuGOEiu_6KAokdpYQ-1
X-Mimecast-MFC-AGG-ID: IyLSVwuGOEiu_6KAokdpYQ_1798147917
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-9264e1e1959so40501386d6.0
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 13:31:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798147917; x=1798752717; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ohAtYJlhyOyWeerV+W4o2HVDC2lwV2htsqS5zUpf9fc=;
 b=OO3XK2/V+O8cMlBDu4OETPLnTzBWyO1qb5n4t0VknAjfgHnO/Aq8IbXZ8zdUQiRhSq
 KqyoJ4k2OF3y212fmkvAGpRLm3FfSXk68SHzw7zE3dKn0eTcw1NQ2fWagFzIkb1JedZp
 4qWQKF91tTYFDEty47MbxguzoK5BiMzwR1M426kABqCZPbjRpXa6hwrwiT38dtjKt+sK
 Zif96rzgZ2z+CthbjMMfQ+FOPcjwMg8aqhfTS+dZ4TpLnVbu2+NvTRhpJ8A1++234ucZ
 nnqnY2841rw36Pd+708KRmysSuZC4FoiOemY+FTnwyCk/rD+KlW4vYBkPjz1ea+DWbSf
 ixdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798147917; x=1798752717;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ohAtYJlhyOyWeerV+W4o2HVDC2lwV2htsqS5zUpf9fc=;
 b=nMWgP/xdG1vfEQcnmxBSEvMPrM6GtKQajGh1/eSJYp8a/cs82h/UKtzDeifQtKW01D
 haZCmUOECDkHZSurUr1jJlcFSFcR7cbwyn7yftwoWunm0gQAkDDquXCge/t/nKeIMFu4
 /L0jGS3DfURpKZbv22XyKzpNtPn3/VdoCRytPMNOpZGIanSQsNJSKeilGtMNGFIsoUhg
 r42cqTCBVK5ALM3XZh4p0weIeyX7Gpp+Q2edwtf+JPpZecMWjtRf9ESGdvl+CReRbhrn
 QNHzrukzFIBdHU5Zukw/ANq9N8LtYEqKO+YMJRvVVs+ZqH/W0iQY1M23ITpqRNdQIUzz
 2/fQ==
X-Gm-Message-State: AB4q+uHF2NXX9gz/ag3wod51wvLqcKVE4wa9W2R6b84d3IDmjVkm66+e
 TAjg/+3qPpOx2jnYVcGhtIcS2ioxvGo4Oe9O/gq8PEcRafH7fDKCrik/T2aKXic72G8uAYz9iqB
 pp1w6blOaIeKrAwnib+TY/9aYuIJEhwcxYMfJILFIwMKs0PVIZ/MPmlP/
X-Gm-Gg: AZFdTZcCYrTCQNSX7uj4WH/cARTXyUYvO3mjkLWNegMDtTMYCP/p38wDboRicGZ6bAl
 ozLiCadXViMfKS2k3SthAlcki9frfM+Iu+aJQyEukJREW9nGjsdXUjflAmh3Lk/2dCTanFwyU3J
 dXcLUz996AfKE5mxXIyDCgim8RvYSpAaXMX9Bn52ukYnFRU88WYDMlC1znWHV0hLCAIhwn9uoYr
 iimNHpcp6Yr6Sodv3IYRGNjonVTzz4yOFvznJYHZSbJ5oTXfxbigDnVqUBh6/qTcCGBuR9DhzH6
 F3PNea+eAoh8YnAlxPqujsiyq7AQ5V3BiELGF8u1uovAbLcVvm6Xfj08mGDTvj7+6TD30WFOj/A
 r5/Lw4AcCQ0CNwNr40r8FyHS/QX4YV7adq6OG9iB6pZb3Z3WCsOnSJwM=
X-Received: by 2002:ad4:5cc9:0:b0:926:6023:3344 with SMTP id
 6a1803df08f44-926602333fdmr33001946d6.49.1798147916847; 
 Thu, 24 Dec 2026 13:31:56 -0800 (PST)
X-Received: by 2002:ad4:5cc9:0:b0:926:6023:3344 with SMTP id
 6a1803df08f44-926602333fdmr33000766d6.49.1798147915459; 
 Thu, 24 Dec 2026 13:31:55 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9249900e86esm99658186d6.12.2026.12.24.13.31.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 13:31:54 -0800 (PST)
Date: Thu, 24 Dec 2026 16:31:53 -0500
From: Peter Xu <peterx@redhat.com>
To: Dongli Zhang <dongli.zhang@oracle.com>
Cc: qemu-devel@nongnu.org, david@kernel.org, imammedo@redhat.com,
 maciej.szmigiero@oracle.com, farosas@suse.de, mark.kanda@oracle.com,
 bchaney@akamai.com, pierrick.bouvier@oss.qualcomm.com,
 alex@shazbot.org, clg@redhat.com, yi.l.liu@intel.com,
 eric.auger@redhat.com, zhenzhong.duan@intel.com, mst@redhat.com,
 cohuck@redhat.com, pbonzini@redhat.com, armbru@redhat.com,
 eblake@redhat.com
Subject: Re: [PATCH 19/21] monitor/qmp: close LUO session when resuming
 source QEMU
Message-ID: <ay2PSZH7-6-C2Ipk@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261012235727.398133-1-dongli.zhang@oracle.com>
 <20261012235727.398133-20-dongli.zhang@oracle.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261012235727.398133-20-dongli.zhang@oracle.com>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.435,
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Oct 12, 2026 at 11:56:15PM +0000, Dongli Zhang wrote:
> After a successful cpr-luo migration, the source QEMU remains paused and
> keeps the LUO session open for the upcoming kexec. If the user instead
> resumes the source QEMU with the cont command, close the LUO session
> before restarting the VM.
> 
> Signed-off-by: Dongli Zhang <dongli.zhang@oracle.com>
> ---
>  monitor/qmp-cmds.c | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
> diff --git a/monitor/qmp-cmds.c b/monitor/qmp-cmds.c
> index 7525a88e04..fc66618c47 100644
> --- a/monitor/qmp-cmds.c
> +++ b/monitor/qmp-cmds.c
> @@ -32,6 +32,7 @@
>  #include "qapi/type-helpers.h"
>  #include "hw/mem/memory-device.h"
>  #include "hw/intc/intc.h"
> +#include "migration/cpr.h"
>  #include "migration/misc.h"
>  
>  NameInfo *qmp_query_name(Error **errp)
> @@ -113,6 +114,12 @@ void qmp_cont(Error **errp)
>              error_propagate(errp, local_err);
>              return;
>          }
> +        /*
> +         * If the user resumes the source QEMU after a completed cpr-luo
> +         * migration, close the LUO session fd. This is a nop for other
> +         * migration modes or regular operation.
> +         */
> +        cpr_luo_abort();

Let's try to not hard-code cpr; would a vmstate notifier work?

>          vm_start();
>      }
>  }
> -- 
> 2.43.5
> 

-- 
Peter Xu

