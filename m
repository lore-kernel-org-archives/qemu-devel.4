Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F14F606A68A
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 20:33:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hQzDhBES
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xidsC-0000MQ-Mz; Tue, 29 Dec 2026 15:32:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aliwehab@gmail.com>)
 id 1xidSl-0001Rg-Ov
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 15:06:29 -0500
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aliwehab@gmail.com>)
 id 1xidSj-00015H-9d
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 15:06:27 -0500
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-4f16c8604f0so1141412f8f.2
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 12:06:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798574783; x=1799179583; darn=nongnu.org;
 h=mime-version:content-type:msip_labels:content-language
 :accept-language:message-id:date:thread-index:thread-topic:subject
 :cc:to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Hk/MZccIIwPLrPxcAcTmCBsjPjvZzdrwR7N7OysRikU=;
 b=hQzDhBESsibZtMHtqCbx9Zpab+GZtSQrvz9wT8TylRiVhc0+o/RJHOzKYtRdxDUi/B
 rBiYCC/JM7nPOuaw0L7u0Ur+fzm6XfyZKWippylkxBrwDkekMVqm1csApE5h4O1/YuvG
 QH8QGLQmlE4Y0HdmInYbSJT5g+2zv+VOYTOLqr+9rfao336n7Lifsa6OTVsJOcJNSlAu
 C8bASgrqZamqY4Vx9mwq3Sfz4dyRnJCHkIp5ByobXLq0EQJLMXaQ4gIEyRDrB4eX0tll
 JCgg9aU/EOid20sd8d//D8jTSfbkUfWWfuT9DYJS4pIN479+wZ771E4Dg5sqbcdkIewG
 CB0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798574783; x=1799179583;
 h=mime-version:content-type:msip_labels:content-language
 :accept-language:message-id:date:thread-index:thread-topic:subject
 :cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Hk/MZccIIwPLrPxcAcTmCBsjPjvZzdrwR7N7OysRikU=;
 b=QmD6FjMiKZmRJVedCrTgUixsvA1I3wQNF2cv9MQdxTed24NM7xZWq2W/KUyx8vkwpP
 zROuROdhaL8sfut1rEESxD1aiCTv2OMNCfLV8qiWjfvj2P2azty8sT0cmu85k5h+V4uW
 HS9gQ6FVjmEUov86xsgsK0AHfGqKLtw+nt0ejq+IjYdjTJNsEdRb3TCLVKXGlvYiRIbm
 hRjuwPzEnntsgcWXO63crTnodNKZvWfBcA4HaBtgQd7aZnAwcQzMCY0ST9iN9TX9KA/U
 q2VyY6ZpV33WhdEscWpUp8hWiMhJjRqUofhZT74nrJdg3Pqhyhn0ro2v4MFvcpN08U/D
 xtdA==
X-Gm-Message-State: AB4q+uFSxogftfknPjRyF4paoBiqP+//NrM1TbRTVXzRKXwzg7ywfR2C
 Nim3OoMsPpcfyaqahaFzzxqKuXfX1e7xJnWwho7fJQ49xwm0038RgDjBOwvelxuQ
X-Gm-Gg: AZFdTZcwgP4wQlfONHUZPndNtg5sCRVlFe6PAwCn1HLXy9UC8PUICJ4N1O60XdLhum3
 aELqbMdSYjyRaqq0BNKrJfi7Xzhd5zzy/0fJU+6GJZYNji215xN8VbQCM1AJpwAsl9odhcnSaxA
 k4cAQMnIYvcPDVibjzEBlFZB9mF3fpyAQAYirQZjxhiL0TeEopYy7eORJshSEOHCdlbUXi+JOu1
 UE690sFlWYRyTF1X4ch6b3cj9Q7KZE1G5SYeomdthh8Ifv6mfNeCLXR2zqOdV0YHiC/HvOwZct6
 UCTOXemy5zKCGeq8+1ePgqDAjkwrcehMzAeyDJc0/5JGO1tUkYGXoKjzNn1ytyweao9tDdrerL4
 6bmqD5aJp3DicdX0pTeg0ZMvM8s2EYTbmLslH7hgQRcF16M4drhqa/vO+sde4nJjc3D7SCB96uL
 Cc0VunYNjaxY5VdTkMCKG79AuZcPjeoEPzGxcCJfkzp/BJlIcvhd+FGJGeCNiofHaIIRu6Odxoz
 0CawxvoPhsTnY8HpkLszQhjlj+9vdyStZD4baQxGJ3jGfVZjhFnSEd7CPjQunC5nDN7t8UVuvMv
 u3+tBEpdWpvsxQ50Yy6Xt8Jr3ioM4+2MpFLP4thwxphPBb+6tzmPq9GlSyM0mdlCDrFnrIvTDE8
 Pcmx2PU1qhW0Ydiy11NiR0X9snqQsn0AMUQE=
X-Received: by 2002:a05:600c:83c4:b0:4bb:b6a5:3747 with SMTP id
 5b1f17b1804b1-4bdcf8a0addmr352123045e9.18.1798574782405; 
 Tue, 29 Dec 2026 12:06:22 -0800 (PST)
Received: from DU2P193MB2211.EURP193.PROD.OUTLOOK.COM ([2603:1026:c02:445e::5])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2e934bsm785642615e9.3.2026.12.29.12.06.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 12:06:22 -0800 (PST)
From: Ali Wehab <aliwehab@gmail.com>
To: "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
CC: "mst@redhat.com" <mst@redhat.com>, "lukasstraub2@web.de"
 <lukasstraub2@web.de>, "peterx@redhat.com" <peterx@redhat.com>,
 "farosas@suse.de" <farosas@suse.de>, "qemu-stable@nongnu.org"
 <qemu-stable@nongnu.org>
Subject: [PATCH] hw/isa/lpc_ich9: make the RCRB remap in post_load idempotent
Thread-Topic: [PATCH] hw/isa/lpc_ich9: make the RCRB remap in post_load
 idempotent
Thread-Index: AQHdl9ARdktXviyA00KsWFN8ONeftw==
X-MS-Exchange-MessageSentRepresentingType: 1
Date: Tue, 29 Dec 2026 20:06:19 +0000
Message-ID: <DU2P193MB22115DA0501870F994626B21FF21A@DU2P193MB2211.EURP193.PROD.OUTLOOK.COM>
Accept-Language: ar-SA, en-US
Content-Language: ar-SA
X-MS-Has-Attach: 
X-MS-Exchange-Organization-SCL: -1
X-MS-TNEF-Correlator: 
X-MS-Exchange-Organization-RecordReviewCfmType: 0
msip_labels: 
Content-Type: multipart/alternative;
 boundary="_000_DU2P193MB22115DA0501870F994626B21FF21ADU2P193MB2211EURP_"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42b;
 envelope-from=aliwehab@gmail.com; helo=mail-wr1-x42b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 29 Dec 2026 15:32:41 -0500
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--_000_DU2P193MB22115DA0501870F994626B21FF21ADU2P193MB2211EURP_
Content-Type: text/plain; charset="windows-1256"
Content-Transfer-Encoding: quoted-printable

ich9_lpc_post_load() calls ich9_lpc_rcba_update(lpc, 0), i.e. it
assumes the root complex register block (rcrb_mem) is not mapped
when device state is loaded. That holds for a normal incoming
migration, but not for COLO: at every checkpoint the secondary loads
the device state again (qemu_load_device_state() from
colo_incoming_process_checkpoint()) into a machine that has been
running, so rcrb_mem is still mapped and adding it again trips
memory_region_add_subregion_common: Assertion `!subregion->container'
and the secondary aborts at the first checkpoint on every q35 guest.
The i440fx machine has no RCRB and is not affected.
Decide whether to unmap from the state of the region itself instead of
from a caller-supplied old RCBA value. This also lets the config write
and reset paths drop their rcba_old bookkeeping; their behaviour does
not change, since the region is mapped exactly when the old RCBA had
the enable bit set.
Reproducer: start a q35 guest and a q35 secondary with
"-incoming defer", enable x-colo on both, migrate-incoming on the
secondary, migrate on the primary; the secondary aborts as soon as the
first checkpoint is loaded.
Signed-off-by: Ali Abdul Wahhab <aliwehab@gmail.com>
________________________________
hw/isa/lpc_ich9.c | 18 +++++++++++-------
1 file changed, 11 insertions(+), 7 deletions(-)
diff --git a/hw/isa/lpc_ich9.c b/hw/isa/lpc_ich9.c
index b55b513..ae5aaee 100644
--- a/hw/isa/lpc_ich9.c
+++ b/hw/isa/lpc_ich9.c
@@ -515,11 +515,17 @@
}
/* config:RCBA /
-static void ich9_lpc_rcba_update(ICH9LPCState lpc, uint32_t rcba_old)
+static void ich9_lpc_rcba_update(ICH9LPCState lpc)
{
uint32_t rcba =3D pci_get_long(lpc->d.config + ICH9_LPC_RCBA);

  *
if (rcba_old & ICH9_LPC_RCBA_EN) {
  *
/*
  *
* Look at the region itself, not at the old RCBA value: on incoming
  *
* migration the config space is overwritten before post_load runs, and
  *
* with COLO the state is loaded again into a running secondary whose
  *
* RCRB is already mapped.
  *
/
  *
if (memory_region_is_mapped(&lpc->rcrb_mem)) {
     *
memory_region_del_subregion(get_system_memory(), &lpc->rcrb_mem);
}
if (rcba & ICH9_LPC_RCBA_EN) {
  *
@@ -558,7 +564,7 @@
     *
ICH9LPCState lpc =3D opaque;

ich9_lpc_pmbase_sci_update(lpc);

  *
ich9_lpc_rcba_update(lpc, 0 /* disabled ICH9_LPC_RCBA_EN /);
  *
ich9_lpc_rcba_update(lpc);
     *
ich9_lpc_pmcon_update(lpc);
return 0;
}
  *
@@ -567,7 +573,6 @@
     *
uint32_t addr, uint32_t val, int len)
{
ICH9LPCState lpc =3D ICH9_LPC_DEVICE(d);
  *
uint32_t rcba_old =3D pci_get_long(d->config + ICH9_LPC_RCBA);

pci_default_write_config(d, addr, val, len);
if (ranges_overlap(addr, len, ICH9_LPC_PMBASE, 4) ||
@@ -575,7 +580,7 @@
ich9_lpc_pmbase_sci_update(lpc);
}
if (ranges_overlap(addr, len, ICH9_LPC_RCBA, 4)) {

  *
ich9_lpc_rcba_update(lpc, rcba_old);
  *
ich9_lpc_rcba_update(lpc);
     *
}
if (ranges_overlap(addr, len, ICH9_LPC_PIRQA_ROUT, 4)) {
pci_bus_fire_intx_routing_notifier(pci_get_bus(&lpc->d));
  *
@@ -592,7 +597,6 @@
     *
{
PCIDevice d =3D PCI_DEVICE(qdev);
ICH9LPCState lpc =3D ICH9_LPC_DEVICE(d);
  *
uint32_t rcba_old =3D pci_get_long(d->config + ICH9_LPC_RCBA);
     *
int i;

for (i =3D 0; i < 4; i++) {
@@ -611,7 +615,7 @@
ich9_cc_reset(lpc);
ich9_lpc_pmbase_sci_update(lpc);

  *
ich9_lpc_rcba_update(lpc, rcba_old);
  *
ich9_lpc_rcba_update(lpc);

lpc->sci_level =3D 0;
lpc->rst_cnt =3D 0;

--_000_DU2P193MB22115DA0501870F994626B21FF21ADU2P193MB2211EURP_
Content-Type: text/html; charset="windows-1256"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dwindows-1=
256">
<style type=3D"text/css" style=3D"display:none;"> P {margin-top:0;margin-bo=
ttom:0;} </style>
</head>
<body dir=3D"ltr">
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
ich9_lpc_post_load() calls ich9_lpc_rcba_update(lpc, 0), i.e. it</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
assumes the root complex register block (rcrb_mem) is not mapped</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
when device state is loaded. That holds for a normal incoming</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
migration, but not for COLO: at every checkpoint the secondary loads</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
the device state again (qemu_load_device_state() from</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
colo_incoming_process_checkpoint()) into a machine that has been</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
running, so rcrb_mem is still mapped and adding it again trips</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
memory_region_add_subregion_common: Assertion `!subregion-&gt;container'</d=
iv>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
and the secondary aborts at the first checkpoint on every q35 guest.</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
The i440fx machine has no RCRB and is not affected.</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
Decide whether to unmap from the state of the region itself instead of</div=
>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
from a caller-supplied old RCBA value. This also lets the config write</div=
>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
and reset paths drop their rcba_old bookkeeping; their behaviour does</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
not change, since the region is mapped exactly when the old RCBA had</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
the enable bit set.</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
Reproducer: start a q35 guest and a q35 secondary with</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
&quot;-incoming defer&quot;, enable x-colo on both, migrate-incoming on the=
</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
secondary, migrate on the primary; the secondary aborts as soon as the</div=
>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
first checkpoint is loaded.</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
Signed-off-by: Ali Abdul Wahhab &lt;aliwehab@gmail.com&gt;</div>
<hr>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
hw/isa/lpc_ich9.c | 18 +++++++++++-------</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
1 file changed, 11 insertions(+), 7 deletions(-)</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
diff --git a/hw/isa/lpc_ich9.c b/hw/isa/lpc_ich9.c</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
index b55b513..ae5aaee 100644</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
--- a/hw/isa/lpc_ich9.c</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
+++ b/hw/isa/lpc_ich9.c</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
@@ -515,11 +515,17 @@</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
}</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
/* config:RCBA <i>/</i></div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
-static void ich9_lpc_rcba_update(ICH9LPCState <i>lpc, uint32_t rcba_old)</=
i></div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
+static void ich9_lpc_rcba_update(ICH9LPCState <i>lpc)</i></div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
{</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
uint32_t rcba =3D pci_get_long(lpc-&gt;d.config + ICH9_LPC_RCBA);</div>
<ul>
<li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, C=
alibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">if (rcba_old &amp; ICH9_LPC_RCBA_EN) {</div>
</li><li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServi=
ce, Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">/*</div>
</li><li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServi=
ce, Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">* Look at the region itself, not at the old RCBA=
 value: on incoming</div>
</li><li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServi=
ce, Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">* migration the config space is overwritten befo=
re post_load runs, and</div>
</li><li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServi=
ce, Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">* with COLO the state is loaded again into a run=
ning secondary whose</div>
</li><li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServi=
ce, Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">* RCRB is already mapped.</div>
</li><li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServi=
ce, Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation"><i>/</i></div>
</li><li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServi=
ce, Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">if (memory_region_is_mapped(&amp;lpc-&gt;rcrb_me=
m)) {</div>
</li><ul>
<li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, C=
alibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0); displa=
y: block;">
<div role=3D"presentation">memory_region_del_subregion(get_system_memory(),=
 &amp;lpc-&gt;rcrb_mem);</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">}</div>
</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">if (rcba &amp; ICH9_LPC_RCBA_EN) {</div>
</div>
</li></ul>
<li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, C=
alibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0); displa=
y: block;">
<div role=3D"presentation">@@ -558,7 +564,7 @@</div>
</li><ul>
<li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, C=
alibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0); displa=
y: block;">
<div role=3D"presentation">ICH9LPCState <i>lpc =3D opaque;</i></div>
</li></ul>
</ul>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
ich9_lpc_pmbase_sci_update(lpc);</div>
<ul>
<li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, C=
alibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">ich9_lpc_rcba_update(lpc, 0 /* disabled ICH9_LPC=
_RCBA_EN
<i>/);</i></div>
</li><li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServi=
ce, Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">ich9_lpc_rcba_update(lpc);</div>
</li><ul>
<li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, C=
alibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0); displa=
y: block;">
<div role=3D"presentation">ich9_lpc_pmcon_update(lpc);</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">return 0;</div>
</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">}</div>
</div>
</li></ul>
<li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, C=
alibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0); displa=
y: block;">
<div role=3D"presentation">@@ -567,7 +573,6 @@</div>
</li><ul>
<li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, C=
alibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0); displa=
y: block;">
<div role=3D"presentation">uint32_t addr, uint32_t val, int len)</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">{</div>
</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">ICH9LPCState <i>lpc =3D ICH9_LPC_DEVICE(d);</i><=
/div>
</div>
</li></ul>
<li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, C=
alibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">uint32_t rcba_old =3D pci_get_long(d-&gt;config =
+ ICH9_LPC_RCBA);</div>
</li></ul>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
pci_default_write_config(d, addr, val, len);</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
if (ranges_overlap(addr, len, ICH9_LPC_PMBASE, 4) ||</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
@@ -575,7 +580,7 @@</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
ich9_lpc_pmbase_sci_update(lpc);</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
}</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
if (ranges_overlap(addr, len, ICH9_LPC_RCBA, 4)) {</div>
<ul>
<li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, C=
alibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">ich9_lpc_rcba_update(lpc, rcba_old);</div>
</li><li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServi=
ce, Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">ich9_lpc_rcba_update(lpc);</div>
</li><ul>
<li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, C=
alibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0); displa=
y: block;">
<div role=3D"presentation">}</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">if (ranges_overlap(addr, len, ICH9_LPC_PIRQA_ROU=
T, 4)) {</div>
</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">pci_bus_fire_intx_routing_notifier(pci_get_bus(&=
amp;lpc-&gt;d));</div>
</div>
</li></ul>
<li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, C=
alibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0); displa=
y: block;">
<div role=3D"presentation">@@ -592,7 +597,6 @@</div>
</li><ul>
<li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, C=
alibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0); displa=
y: block;">
<div role=3D"presentation">{</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">PCIDevice <i>d =3D PCI_DEVICE(qdev);</i></div>
</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">ICH9LPCState <i>lpc =3D ICH9_LPC_DEVICE(d);</i><=
/div>
</div>
</li></ul>
<li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, C=
alibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">uint32_t rcba_old =3D pci_get_long(d-&gt;config =
+ ICH9_LPC_RCBA);</div>
</li><ul>
<li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, C=
alibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0); displa=
y: block;">
<div role=3D"presentation">int i;</div>
</li></ul>
</ul>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
for (i =3D 0; i &lt; 4; i++) {</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
@@ -611,7 +615,7 @@</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
ich9_cc_reset(lpc);</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
ich9_lpc_pmbase_sci_update(lpc);</div>
<ul>
<li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, C=
alibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">ich9_lpc_rcba_update(lpc, rcba_old);</div>
</li><li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServi=
ce, Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">ich9_lpc_rcba_update(lpc);</div>
</li></ul>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
lpc-&gt;sci_level =3D 0;</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
lpc-&gt;rst_cnt =3D 0;</div>
</body>
</html>

--_000_DU2P193MB22115DA0501870F994626B21FF21ADU2P193MB2211EURP_--

