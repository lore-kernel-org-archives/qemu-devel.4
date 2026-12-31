Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91A48606A685
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 14:15:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xyEDvjq5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjGwC-0004Lo-4v; Thu, 31 Dec 2026 09:15:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mseung2@gmail.com>) id 1xjFHn-0001ws-OI
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 07:29:39 -0500
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mseung2@gmail.com>) id 1xjFHl-0005UW-RY
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 07:29:39 -0500
Received: by mail-ej1-x62a.google.com with SMTP id
 a640c23a62f3a-c521de65d01so1066800066b.1
 for <qemu-devel@nongnu.org>; Thu, 31 Dec 2026 04:29:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798720176; cv=none;
 d=google.com; s=arc-20260327;
 b=SFQmI9guCmiCVWP7Q+DQ/SXS55wOglb8Od5FTzWfmfo9Qo0DbHdea04CuIdThzRM7Y
 wltGUaauuUEeLM6adTFEUJA2HHDUTl9na2ssnyC+h4xMhPR0q3aTESJ81ck/+O4EfGVv
 4SsOjRaXBP2WNZ3zI/P5ZCN2roy2XmGMNR7MMj6ZsviHoX6WiyZbZ5aaFwMxpSlL5qmI
 iLLJgr6NwA4egHKe54nAjb2xkzoNKPPcKbHNn8kKZzeRvlo4yU9cUNTy9sUy3wxb8rmr
 DmPEiWqsu38GGPU+CqEtJLduvSPSAxlfybM5OyoC4/F/jD90RkVPUOn9ussTtl2lx80T
 wKgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=eXi8jS1cg6xVpbQoPg7L1hx8AHV6/XVj0kOUy1tIsbM=;
 fh=drSQJBE+M1S/wLY7gQwEDTpRYQFehFrEnSvc7Mp7eLM=;
 b=RNbz50D3JegND4FmMhNKQ65JmHBd+UjI/hDmOSQLZAq8YWG1AQV29LUYGPJ5rYm503
 k9wYt/SpuK8XK0mjZ+LghCg09UlFis1m7TyMlLVd3HYJHO+D/ghkIQDu6FTcnCUd791L
 Auy+yMiVOIQSXy8rFhi+4nUvKa5nNr0JbtZbhWh9JpcjbRN7hipgFQji/mUbrBI0BhZN
 DqX0ZD7L06d4WypVGqLfhbyEiHTZTsTprmuoGb5NsrTqmWBcmpQIlt7qkfLut+U5Nc7P
 RGRAzHiBp+i2UQVAzXNcUHgjILmHKzwiAQv3Lxo7e53sBin6qb5xv85E5o4+2aqjn+pP
 kTQA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798720176; x=1799324976; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=eXi8jS1cg6xVpbQoPg7L1hx8AHV6/XVj0kOUy1tIsbM=;
 b=xyEDvjq5dtTmqxXshU03tOTzKMPi5CWkoddXVIbb62yMwT2A/kUiEzOwoHc3J9WhQ+
 KxKZxu802zII5nYCrLYAE2dzk2gY+LqXXWZbzVp1X78iJD0TrmLf6WTqN7+kZ0fxUJyJ
 rJpKY+L9HSlVf/R/ypCHGL8PvURy/h+OITUBiF7dzc0YW/KDUqkpkUl/MigrBU/kY6RT
 QYQkaDQbInJndYhQV6KmwK4ga7ukWJkKIkYmsNmYxMyYUFdv354WoluF/tB1qTOH7Ms8
 Gkj1AWGsLRwqiLMiogiYci3SuN1deFHlWdhuJzZ983hK76kc1tnDiUrzcH85uPcSWpU2
 eKAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798720176; x=1799324976;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=eXi8jS1cg6xVpbQoPg7L1hx8AHV6/XVj0kOUy1tIsbM=;
 b=arebn4mtf2dN/+K9W6DVaQBIp0BJlntonJLVpswukrJBHHNRrZCblMIInZHA6Dw7Hq
 drPvqlSO2LLCy2X9z1WQARh5J+uO7x+GJyjwMcHJZ0dff2dmqYVnG4dU6VJ7o2CE/2iP
 ag1V4kS1i4X3cm5PNiisKZueJREOA5vGgY6S/wNcFV1wOXO0KYqdqrUOaVBLG3jLcmMi
 8esp6zI5ex7hUNYYWdTQtyITup2jaBxthTbDfVQXAfJmf3kIf3OEDkfko5W9V4uG6nnf
 q6v960h5iTZ0vnTIe+ImQJNQtiUHkjIfdOHlkK5Bgyr7Jxp53ulVYKns1cC9PxMBql4S
 qmzw==
X-Gm-Message-State: AB4q+uGz2i1clWV5+LuTIHE5JO0O5rrIC/5+KvyunAIEq9OTYmybZDvz
 HfW0lAP8veSQe7sqDEqASM7DkoZj9LLbmEacwk9gXGi/J2ZXri++1NI4rq27JHJXcijQrH8YP0D
 8FwO8lR+r6ubF/Y5ZXztSuDvj4Ki8OXQ=
X-Gm-Gg: AZFdTZew68lsJWTuI3IeY6cTRlZhpRFSH0EI3tsHjxhorR72Jb7lOL2dfApjtQb3KwY
 zmsbn4kGxwZUjYuoVCwFCwx6tJfQln2OaiUrvBASmdb7eEkcX349SvzcFuEzSQgg/AUsihg5k0/
 uxlUlk5gUUDr82DZBdipGqOiyyLaNYmxyXansUrxvb8jv8/V4Qvy3k9irSIGG+5fWOOpoGoNFhD
 sYCYqkosKiV5/i+/tJv8YEe8h0aU48iHPSTLNsDeefXM8NtBVzPknpUVQXc8z69RKkXskKkIDDx
 jst6efHAkA5XJbd854DVnVHCwNtTejgzuqC9cSN+LJRlcnYVDbaSAJn1cX5JRPXfyIUUX/PPtJU
 b19jlWavWTRec1qMmZOZJmc9b4nApXzeuuCQVXoFn890jDdDxKYrU0dQqGovF4sk0iPkhjwyo2r
 3REqHUrA==
X-Received: by 2002:a17:907:3e23:b0:c59:91cc:a651 with SMTP id
 a640c23a62f3a-c59ea948a99mr1792002966b.40.1798720175494; Thu, 31 Dec 2026
 04:29:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: mseung2 <mseung2@gmail.com>
Date: Thu, 31 Dec 2026 21:29:24 +0900
X-Gm-Features: Aa3M54oXY6ctbO--ha3fmuNZlg87eC28OSzKWHZpDzgKnWM5MB2V3PYSly28szk
Message-ID: <CAL9xXxV0nxOSjv9XA9kc5t-+N30Cr2jFgVhm6Jukr-UdkhvG_g@mail.gmail.com>
Subject: Re: [PATCH v3 0/9] virtio-gpu: Do not wait for the main thread during
 reset
To: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
Cc: qemu-devel@nongnu.org, "Michael S. Tsirkin" <mst@redhat.com>, 
 =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>, 
 Dmitry Osipenko <dmitry.osipenko@collabora.com>,
 =?UTF-8?B?QWxleCBCZW5uw6ll?= <alex.bennee@linaro.org>, 
 Gerd Hoffmann <kraxel@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>
Content-Type: multipart/alternative; boundary="0000000000001c5e3d0663ed2d38"
Received-SPF: pass client-ip=2a00:1450:4864:20::62a;
 envelope-from=mseung2@gmail.com; helo=mail-ej1-x62a.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 31 Dec 2026 09:15:10 -0500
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
X-Spam-Status: No, score=0.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000001c5e3d0663ed2d38
Content-Type: text/plain; charset="UTF-8"

In reply to: <20260908-gpu-v3-0-25332a85f909@rsg.ci.i.u-tokyo.ac.jp>

Hi Akihiko,

We hit what looks like the same kind of deadlock in production, but
triggered by PCI hotplug rather than shutdown. I am sharing it in case
it helps this series.

Setup: QEMU 8.2.2 (Ubuntu 1:8.2.2+ds-0ubuntu1.10), KVM, machine
pc-i440fx-8.2, -device virtio-vga. OpenStack attaches a second
virtio-blk disk with device_add while the Ubuntu 24.04 guest is still
booting.

Symptom: device_add never returns, the main loop stops, the guest
hangs, and SIGTERM is not handled (libvirt has to use SIGKILL).

Backtrace (8.2.2 with debug symbols):

  main thread:
    qmp_device_add (system/qdev-monitor.c:871)
      -> drain_call_rcu (util/rcu.c:364)                 waiting
  call_rcu thread:
    synchronize_rcu -> wait_for_readers (util/rcu.c:136) waiting
  CPU 1/KVM (frames recovered from a stack scan):
    memory_region_dispatch_write -> virtio_pci_reset
      -> virtio_reset -> virtio_gpu_reset
      -> qemu_cond_wait_impl(reset_cond, BQL)            waiting
  CPU 0/KVM: in KVM_RUN, 100% CPU

So the vCPU resets virtio-gpu and waits for the main loop to run
reset_bh, while the main loop waits in drain_call_rcu for a grace
period that this vCPU seems to block.

Timing: it only happens when device_add arrives within about 50 ms of
the moment the guest kernel binds virtio-pci to the virtio-vga device
(right after "ACPI: \_SB_.LNKB: Enabled at IRQ 10" in the guest log).
Hotplugging 8 disks back to back around that point hung 7 of 19
boots. Attaching a few seconds after the VM became active, as in
production, hung 1 of 51. Starting the guest with the disk already
attached never hung (0 of 16).

The cover letter mentions that the original deadlock is hard to
reproduce now. Could you tell me whether patch 5/9 is expected to
cover this hotplug path as well? If it helps, I may be able to try the
series with this reproducer.

The reproduction and the analysis were done with help from an AI
assistant (Claude).

Thanks,
mseung2

--0000000000001c5e3d0663ed2d38
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_default" style=3D"font-family:gulim,sa=
ns-serif">In reply to: &lt;<a href=3D"mailto:20260908-gpu-v3-0-25332a85f909=
@rsg.ci.i.u-tokyo.ac.jp">20260908-gpu-v3-0-25332a85f909@rsg.ci.i.u-tokyo.ac=
.jp</a>&gt;<br><br>Hi Akihiko,<br><br>We hit what looks like the same kind =
of deadlock in production, but<br>triggered by PCI hotplug rather than shut=
down. I am sharing it in case<br>it helps this series.<br><br>Setup: QEMU 8=
.2.2 (Ubuntu 1:8.2.2+ds-0ubuntu1.10), KVM, machine<br>pc-i440fx-8.2, -devic=
e virtio-vga. OpenStack attaches a second<br>virtio-blk disk with device_ad=
d while the Ubuntu 24.04 guest is still<br>booting.<br><br>Symptom: device_=
add never returns, the main loop stops, the guest<br>hangs, and SIGTERM is =
not handled (libvirt has to use SIGKILL).<br><br>Backtrace (8.2.2 with debu=
g symbols):<br><br>=C2=A0 main thread:<br>=C2=A0 =C2=A0 qmp_device_add (sys=
tem/qdev-monitor.c:871)<br>=C2=A0 =C2=A0 =C2=A0 -&gt; drain_call_rcu (util/=
rcu.c:364) =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 waiting<=
br>=C2=A0 call_rcu thread:<br>=C2=A0 =C2=A0 synchronize_rcu -&gt; wait_for_=
readers (util/rcu.c:136) waiting<br>=C2=A0 CPU 1/KVM (frames recovered from=
 a stack scan):<br>=C2=A0 =C2=A0 memory_region_dispatch_write -&gt; virtio_=
pci_reset<br>=C2=A0 =C2=A0 =C2=A0 -&gt; virtio_reset -&gt; virtio_gpu_reset=
<br>=C2=A0 =C2=A0 =C2=A0 -&gt; qemu_cond_wait_impl(reset_cond, BQL) =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0waiting<br>=C2=A0 CPU 0/KVM: in KVM_RUN, =
100% CPU<br><br>So the vCPU resets virtio-gpu and waits for the main loop t=
o run<br>reset_bh, while the main loop waits in drain_call_rcu for a grace<=
br>period that this vCPU seems to block.<br><br>Timing: it only happens whe=
n device_add arrives within about 50 ms of<br>the moment the guest kernel b=
inds virtio-pci to the virtio-vga device<br>(right after &quot;ACPI: \_SB_.=
LNKB: Enabled at IRQ 10&quot; in the guest log).<br>Hotplugging 8 disks bac=
k to back around that point hung 7 of 19<br>boots. Attaching a few seconds =
after the VM became active, as in<br>production, hung 1 of 51. Starting the=
 guest with the disk already<br>attached never hung (0 of 16).<br><br>The c=
over letter mentions that the original deadlock is hard to<br>reproduce now=
. Could you tell me whether patch 5/9 is expected to<br>cover this hotplug =
path as well? If it helps, I may be able to try the<br>series with this rep=
roducer.<br><br>The reproduction and the analysis were done with help from =
an AI<br>assistant (Claude).<br><br>Thanks,<br>mseung2</div></div>

--0000000000001c5e3d0663ed2d38--

