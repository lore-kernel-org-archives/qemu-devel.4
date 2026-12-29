Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3C7D606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 14:51:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=GJZDzRAE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiYXT-0003jn-P3; Tue, 29 Dec 2026 09:50:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYXS-0003jI-6c
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 09:50:58 -0500
Received: from msg-3.mailo.com ([213.182.54.8] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYXP-0007gI-Uh
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 09:50:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798555848; bh=fZ9Nvvd+TSkRqXIdiHHYBAdjcP7fQkxDmGAy25Sx7P8=;
 h=X-EA-Auth:Message-ID:Date:MIME-Version:Subject:To:Cc:References:
 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
 b=GJZDzRAE5wKQI8Ya4SGrnK51zUWPcfWVIz//b47tw5yTCola3nlHFTLmWUCmDIt/P
 XJRvQgi64Y5GLRE/HMyldPSge2BIi0RRq7Mve9mM5QF1rv4YHOn8ZnIUZunbLpBeVT
 V1Qp1J1RV9RaCtRlaTsOjb3NlIDvO0gxdu2ZtoTs=
Received: by be1-8.in.mailobj.net [192.168.91.18] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 15:50:48 +0100 (CET)
X-EA-Auth: W6gT7WiQbICungENDkseCIdD8BZs2xao6AYJNfndQccM6lEfJWr5twyH+U5lm/V7TjSfzWSgM7l+LwqLa2SuNucnv2S8wnQh
Message-ID: <25fafeb5-d749-45ac-a4d9-c828abb3856d@mailo.com>
Date: Tue, 29 Dec 2026 15:50:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 0/4] hw/i386: let -usb create qemu-xhci on new pc and
 q35 machine types
Content-Language: en-US
To: Junjie Cao <junjie.cao@linux.dev>, qemu-devel@nongnu.org
Cc: mst@redhat.com, pbonzini@redhat.com, zhao1.liu@intel.com,
 richard.henderson@linaro.org, farosas@suse.de, lvivier@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, thuth@redhat.com,
 peter.maydell@linaro.org, kraxel@redhat.com, berrange@redhat.com,
 marcandre.lureau@redhat.com, deller@gmx.de, clg@redhat.com,
 jamin_lin@aspeedtech.com
References: <20261104131810.2063834-1-junjie.cao@linux.dev>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@mailo.com>
In-Reply-To: <20261104131810.2063834-1-junjie.cao@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=213.182.54.8; envelope-from=philmd@mailo.com;
 helo=mailo.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 4/11/26 14:18, Junjie Cao wrote:
> -usb still gives the PIIX3 UHCI on pc and the ICH9 EHCI plus three
> UHCI companions on q35. In May Peter asked whether -usb could give the
> PC machines an xHCI on new machine versions and Gerd agreed [1].
> Daniel's secure-devices series keeps UHCI/OHCI/EHCI in the
> virtualization scope partly because -usb still creates them [2]; older
> machine types keep doing so. From pc-i440fx-12.0 and pc-q35-12.0 on,
> -usb creates qemu-xhci.
> 
> Patch 1 adds the 12.0 machine types so the rest has a version to hang
> off; drop it once the real "hw: add compat machines for 12.0" lands.
> 
> Open question: where the controller sits. It takes 1d.0 on both
> machines; patch 2 says why the PIIX3's own USB function is out. Slot
> 1d has no hardware meaning on i440fx. Alternatives: an interrupt-pin
> property on qemu-xhci so 01.2 can use INTD like the UHCI, or an
> automatic slot as spapr does for nec-usb-xhci, which shifts user
> -device addresses on the new types by one slot. I prefer the fixed
> slot.

Automatic slot assignments (like defaults) is a source of pain, so
fixed slot sounds better.

Your reasonning for not using 01.2 matches the code:

- build_prt() in hw/i386/acpi-build.c routes slot 1 INTA to LNKS,
   the SCI link.
- qemu-xhci uses INTA (hw/usb/hcd-xhci-pci.c:130), while the PIIX3
   UHCI uses INTD (irq_pin = 3).

One concern: on PC, xhci is alone in slot 1d, so likely hot-ejectable
by the guest; old UHCI was not (slot 1 shared with ISA bridge). Is
an ejectable -usb controller on PC machine acceptable? Otherwise we
could add a 'interrupt-pin' property to select INTD on 01.2. This
hot-eject change is mentioned explicitly in patch 2.

Thomas reviewed #2 but I prefer wait for more feedback because
machine type's guest-visible layout is hard to change once merged.

> 
> Checked:
> 
> - SeaBIOS and OVMF (Ubuntu 24.04) drive the xHCI at 00:1d.0 and find
>    the keyboard on both machines.
> - Debian 12 under KVM: xhci_hcd at 1d.0, HID at 480 Mb/s, with MSI and
>    with -global qemu-xhci.msi=off -global qemu-xhci.msix=off (INTx
>    routed, IRQ 10 on pc and 16 on q35). pc-q35-11.2 unchanged: ehci-pci
>    plus three uhci_hcd.
> - pc-i440fx-11.2 and pc-q35-11.2 with -usb: a running Debian guest
>    saved by master at d29412cca5 and loaded by this series keeps its
>    USB devices and interrupts.
> - check-qtest-x86_64 passes.
> 
> Windows 7 and earlier do not include an xHCI driver; usb.rst now says
> to use an older machine type or -device piix3-usb-uhci for them.
> 
> Jamin's usbredir-server series turns auto-hub off on new machine
> types [3]. With both, -usb on the new types gives four USB 2 root
> ports and no automatic hub. The two series are independent; Jamin's
> compat entries have to move to hw_compat_11_2 either way.
> 
> [1] https://lore.kernel.org/qemu-devel/agrz1zBDwGc9Bvlo@sirius.home.kraxel.org/
> [2] https://lore.kernel.org/qemu-devel/20261029131241.2275706-29-berrange@redhat.com/
> [3] https://lore.kernel.org/qemu-devel/20261102092201.1729245-1-jamin_lin@aspeedtech.com/
> 
> Junjie Cao (4):
>    hw/i386: add 12.0 machine types (NOT FOR MERGE)
>    hw/i386: let -usb create qemu-xhci on new pc and q35 machine types
>    tests/qtest: check which host controller -usb creates on pc and q35
>    docs/system/devices/usb: describe -usb after the qemu-xhci switch
> 
>   docs/system/devices/usb.rst       |  23 +++--
>   hw/core/machine.c                 |   3 +
>   hw/i386/Kconfig                   |   2 +
>   hw/i386/pc.c                      |  21 +++++
>   hw/i386/pc_piix.c                 |  24 +++++-
>   hw/i386/pc_q35.c                  |  25 +++++-
>   include/hw/core/boards.h          |   3 +
>   include/hw/i386/pc.h              |   7 ++
>   qemu-options.hx                   |   9 +-
>   tests/qtest/meson.build           |   3 +
>   tests/qtest/usb-pc-default-test.c | 135 ++++++++++++++++++++++++++++++
>   11 files changed, 236 insertions(+), 19 deletions(-)
>   create mode 100644 tests/qtest/usb-pc-default-test.c
> 




