Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC155606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 15:39:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=eik.bme.hu header.i=@eik.bme.hu header.a=rsa-sha256 header.s=eik.bme.hu header.b=dTx8cd0q
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xivlL-00043V-Dq; Wed, 30 Dec 2026 10:38:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <balaton@eik.bme.hu>)
 id 1xivlD-00042Q-P8
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 10:38:47 -0500
Received: from zero.eik.bme.hu ([152.66.115.2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <balaton@eik.bme.hu>)
 id 1xivl9-00066Y-W3
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 10:38:43 -0500
Received: from localhost (localhost [127.0.0.1])
 by zero.eik.bme.hu (Postfix) with ESMTP id 53D8B60C099;
 Wed, 30 Dec 2026 16:38:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=eik.bme.hu;
 s=eik.bme.hu; t=1798645115;
 bh=RRx9RNEFJFtmP8bVUpit94kTX6Na4lDwHuXm74as0M4=;
 h=Date:From:To:cc:Subject:In-Reply-To:References;
 b=dTx8cd0qw2aGRNUqe81k+q/9/BtIRKmx+mwNPHLcOgJZ1OsyrPlnf+JqHr9XpoH/c
 0+n3ieSvTjoxufIdKxkM2rs5NJ0VeQ7Op3u8p35sxtDsJQIlAbWc2USA60z0X68+05
 YF5ZhrtI+A+b2iWKjzqE/SNvvZWVzG0KrX+iKM8DgQpcn2Q3Pm2UTlIfIjVtDlyyVK
 6FYO6+7G12doDWgz+mnImvBohkPrurx8W/onRzO6WpKrxTPdGtB616YDkXhDrW2XBG
 P/xAHJrb2YIYw+HhbDan0lwTn/WVoXSLaG/55ZsdcE4G2pqLQKNTihaO2Rf+FQbltP
 sdcragW66eX+A==
X-Virus-Scanned: amavis at eik.bme.hu
Received: from zero.eik.bme.hu ([127.0.0.1])
 by localhost (zero.eik.bme.hu [127.0.0.1]) (amavis, port 10028) with ESMTP
 id zsPhIAh5UplN; Wed, 30 Dec 2026 16:38:32 +0100 (CET)
Received: by zero.eik.bme.hu (Postfix, from userid 432)
 id CE23B60C098; Wed, 30 Dec 2026 16:38:32 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by zero.eik.bme.hu (Postfix) with ESMTP id CBAA7139B4A;
 Wed, 30 Dec 2026 16:38:32 +0100 (CET)
Date: Wed, 30 Dec 2026 16:38:32 +0100 (CET)
From: BALATON Zoltan <balaton@eik.bme.hu>
To: Helge Deller <deller@kernel.org>
cc: qemu-devel@nongnu.org, Fabiano Rosas <farosas@suse.de>, 
 Alexander Bulekov <alxndr@bu.edu>, Stefan Hajnoczi <stefanha@redhat.com>, 
 Fam Zheng <fam@euphon.net>, Paolo Bonzini <pbonzini@redhat.com>, 
 Darren Kenny <darren.kenny@oracle.com>, 
 Laurent Vivier <lvivier@redhat.com>, Craig Lalley <mr_lalley@yahoo.com>, 
 Jens von Bulow <jens@tnt.co.za>, 
 =?ISO-8859-15?Q?Philippe_Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>, 
 =?ISO-8859-15?Q?Philippe_Mathieu-Daud=E9?= <philmd@mailo.com>, 
 Helge Deller <deller@gmx.de>
Subject: Re: [PULL 1/7] hw/scsi/lsi53c895a: Factor out
 lsi_reset_operating_registers()
In-Reply-To: <20261229203750.48144-2-deller@kernel.org>
Message-ID: <68aa9bf5-51b2-d88a-13cf-f8e50a0f508b@eik.bme.hu>
References: <20261229203750.48144-1-deller@kernel.org>
 <20261229203750.48144-2-deller@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed;
 boundary="3866299591-407186943-1798645112=:17131"
Received-SPF: pass client-ip=152.66.115.2; envelope-from=balaton@eik.bme.hu;
 helo=zero.eik.bme.hu
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--3866299591-407186943-1798645112=:17131
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8BIT

On Tue, 29 Dec 2026, Helge Deller wrote:
> From: Craig Lalley <mr_lalley@yahoo.com>
>
> Move the register reset code to its own function, so a software
> reset can use it without going through lsi_soft_reset().
>
> No functional change.

This is too late for this series but it would be nice to wait for review 
before a pull. At least 1-2 weeks is usual especially when there's no rush 
before a freeze.

> Reported-by: Jens von Bulow <jens@tnt.co.za>
> Signed-off-by: Craig Lalley <mr_lalley@yahoo.com>

Please use AI-used-for tag if needed as described in
https://www.qemu.org/docs/master/devel/llm-usage.html
(The reason is that LLMs tend to make different mistakes than people so it 
helps review to know what to look for.)

One more comment below at the end.

> Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
> Signed-off-by: Philippe Mathieu-Daudé <philmd@mailo.com>
> Signed-off-by: Helge Deller <deller@gmx.de>
> ---
> hw/scsi/lsi53c895a.c | 16 +++++++++++++---
> 1 file changed, 13 insertions(+), 3 deletions(-)
>
> diff --git a/hw/scsi/lsi53c895a.c b/hw/scsi/lsi53c895a.c
> index 2a7c6e9c8d..ebc83cc60d 100644
> --- a/hw/scsi/lsi53c895a.c
> +++ b/hw/scsi/lsi53c895a.c
> @@ -270,9 +270,13 @@ static lsi_request *get_pending_req(LSIState *s)
>     return NULL;
> }
>
> -static void lsi_soft_reset(LSIState *s)
> +/*
> + * Reset the controller's own operating registers and sequencer state to
> + * their defaults without touching PCI configuration space, the SCSI bus,
> + * or attached SCSI devices.
> + */
> +static void lsi_reset_operating_registers(LSIState *s)
> {
> -    trace_lsi_reset();
>     s->carry = 0;
>
>     s->msg_action = LSI_MSG_ACTION_COMMAND;
> @@ -339,9 +343,15 @@ static void lsi_soft_reset(LSIState *s)
>     s->sbc = 0;
>     s->csbc = 0;
>     s->sbr = 0;
> +    timer_del(s->scripts_timer);
> +}
> +
> +static void lsi_soft_reset(LSIState *s)
> +{
> +    trace_lsi_reset();
> +    lsi_reset_operating_registers(s);
>     assert(QTAILQ_EMPTY(&s->queue));
>     assert(!s->current);
> -    timer_del(s->scripts_timer);
> }

This leaves only two asserts in this function which looks odd. Why are 
these only needed here and not in other resets? It looks like these 
asserts should be moved elsewhere and this function (thus this patch) is 
not necessary. It's still not too late to clarify this and maybe fix it as 
a follow up.

Regards,
BALATON Zoltan
--3866299591-407186943-1798645112=:17131--

