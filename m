Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3BA2606A336
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 09:16:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pond.sub.org header.i=@pond.sub.org header.a=rsa-sha256 header.s=mail header.b=Ly9ZKBk7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfvxq-0002SB-KB; Tue, 22 Dec 2026 04:15:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xfvxo-0002RF-JC; Tue, 22 Dec 2026 04:15:20 -0500
Received: from oxygen.pond.sub.org ([2a01:4f8:13b:3ad0:1::3])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xfvxm-0007QA-8m; Tue, 22 Dec 2026 04:15:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=pond.sub.org; s=mail;
 t=1797930893; bh=AbyPRSF1DZPedlwSR481xOXt/q6GTBmVshmFhOHWl04=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
 b=Ly9ZKBk7o0AoPEz1T33EOBeDS6vlsZMj4q1Su09/ikSpCJ4qvmCXesEFRoC6FJTej
 iLlM+QDW6TxRN965cZi9+f+yYS24iFV+dKU+4zYzr1HXitO+RRcOjvm9ITO4Z05X02
 no4RY+4gFAkNZMY7t8bgmSLJq6zXu3knc53Zn8/o=
Received: from blackfin.pond.sub.org (p4fd04b0d.dip0.t-ipconnect.de
 [79.208.75.13])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (2048 bits) server-digest
 SHA256) (Client did not present a certificate)
 by oxygen.pond.sub.org (Postfix) with ESMTPSA id 631512172B;
 Tue, 22 Dec 2026 10:14:49 +0100 (CET)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id 1DCCA21E6756; Tue, 22 Dec 2026 10:15:08 +0100 (CET)
From: Markus Armbruster <armbru@pond.sub.org>
To: qemu-devel@nongnu.org
Cc: Patrick Leis <venture@google.com>,  emmanuel.blot@free.fr, Oscar
 Alejandro =?utf-8?Q?S=C3=A1nchez?= Lucero <aleszlucero@gmail.com>,
 "Michael S. Tsirkin" <mst@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, Tyrone Ting <kfting@nuvoton.com>,
 Hao Wu <wuhaotsh@google.com>, Song Gao <17746591750@163.com>,
 Bibo Mao <maobibo@loongson.cn>, Xianglai Li <lixianglai@loongson.cn>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Helge Deller <deller@gmx.de>, Bernhard Beschow <shentey@gmail.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>,
 Yoshinori Sato <yoshinori.sato@nifty.com>,
 Nicholas Piggin <npiggin@gmail.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>,
 Matthew Rosato <mjrosato@linux.ibm.com>, Farhan Ali <alifm@linux.ibm.com>,
 Eric Farman <farman@linux.ibm.com>, Ilya Leoshkevich <iii@linux.ibm.com>,
 David Hildenbrand <david@kernel.org>, Cornelia Huck <cohuck@redhat.com>,
 Halil Pasic <pasic@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org, qemu-riscv@nongnu.org, qemu-s390x@nongnu.org
Subject: Assignments to DeviceState @id considered suspicious (was: [PATCH]
 hw/i2c: pca954x: do not overwrite DeviceState::id in realize)
In-Reply-To: <20261222-pca954x-id-leak-v1-1-23a982a0e96b@gmail.com>
References: <20261222-pca954x-id-leak-v1-1-23a982a0e96b@gmail.com>
Date: Tue, 22 Dec 2026 10:15:08 +0100
Message-ID: <87zetxwuar.fsf@pond.sub.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
Received-SPF: pass client-ip=2a01:4f8:13b:3ad0:1::3;
 envelope-from=armbru@pond.sub.org; helo=oxygen.pond.sub.org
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Oscar's patch removes an assignment to DeviceState member @id because it
overwrites the user's ID, if any, and leaks it for good measure.

Silently overwriting the user's configuration is always wrong.  But even
when there is no overwrite, there is still a name space issue: an ID set
by the code can clash with one set by the user.  This makes any
assignment to DeviceState ID highly suspicious.

We have quite a few of these.

Here's the one in hw/pci-bridge/pci_expander_bridge.c:

    const char *dev_name = NULL;
    [...]
    if (dev->qdev.id && *dev->qdev.id) {
        dev_name = dev->qdev.id;
    }

    ds = qdev_new(type == CXL ? TYPE_PXB_CXL_HOST : TYPE_PXB_HOST);
    if (type == PCIE) {
        [...]
    } else if (type == CXL) {
        [...]
    } else {
        bus = pci_root_bus_new(ds, "pxb-internal", NULL, NULL, 0, TYPE_PXB_BUS);
        bds = qdev_new("pci-bridge");
        bds->id = g_strdup(dev_name);
        qdev_prop_set_uint8(bds, PCI_BRIDGE_DEV_PROP_CHASSIS_NR, pxb->bus_nr);
        qdev_prop_set_bit(bds, PCI_BRIDGE_DEV_PROP_SHPC, false);

No leak, because bds->id is still null: @bds is freshly initialzied, and
@id is not settable with -global.

However, this results in two devices with the same ID!  info qtree shows
them:

    $ qemu-system-x86_64 -nodefaults -display none -S -monitor stdio -device pxb,id=DUPLICATE_ID,bus_nr=1
    QEMU 11.2.50 monitor - type 'help' for more information
    (qemu) info qtree
    bus: main-system-bus
      type System
      dev: pxb-host, id ""
        x-config-reg-migration-enabled = true
        bypass-iommu = false
        bus: pxb-internal
          type pxb-bus
--->      dev: pci-bridge, id "DUPLICATE_ID"
            chassis_nr = 1 (0x1)
            [...]
            busnr = 1 (0x1)
            class PCI bridge, addr 01:00.0, pci id 1b36:0001 (sub 0000:0000)
            bus: DUPLICATE_ID
              type PCI
      [...]
      dev: i440FX-pcihost, id ""
        pci-hole64-size = 2147483648 (2 GiB)
        below-4g-mem-size = 134217728 (128 MiB)
        above-4g-mem-size = 0 (0 B)
        x-pci-hole64-fix = true
        pci-type = "i440FX"
        x-config-reg-migration-enabled = true
        bypass-iommu = false
        bus: pci.0
          type PCI
--->      dev: pxb, id "DUPLICATE_ID"
            bus_nr = 1 (0x1)
            [...]
            busnr = 0 (0x0)
            class Host bridge, addr 00:02.0, pci id 1b36:0009 (sub 1af4:1100)
          [...]
      [...]

There's also a qbus with this same ID, which I don't like, but that
isn't wrong.

Here's the one in hw/arm/virt.c:

    dev = qdev_new(TYPE_PLATFORM_BUS_DEVICE);
    dev->id = g_strdup(TYPE_PLATFORM_BUS_DEVICE);

Again no leak, because dev->id is still null.

However, if the user picks the same ID somehow, we again get two devices
with the same ID:

    $ qemu-system-aarch64 -nodefaults -display none -S -M virt -monitor stdio -device edu,id=platform-bus-device
    QEMU 11.2.50 monitor - type 'help' for more information
    (qemu) info qtree
    bus: main-system-bus
      type System
--->  dev: platform-bus-device, id "platform-bus-device"
        gpio-out "sysbus-irq" 64
        num_irqs = 64 (0x40)
        mmio_size = 33554432 (0x2000000)
        mmio ffffffffffffffff/0000000002000000
      [...]
      dev: gpex-pcihost, id ""
        [...]
        bus: pcie.0
          type PCIE
--->      dev: edu, id "platform-bus-device"
            addr = 01.0
            [...]
          [...]
      [...]

Another one in hw/arm/npcm8xx.c:

    for (i = 0; i < ARRAY_SIZE(s->smbus); i++) {
        object_initialize_child(obj, "smbus[*]", &s->smbus[i],
                                TYPE_NPCM7XX_SMBUS);
        DEVICE(&s->smbus[i])->id = g_strdup_printf("smbus[%d]", i);
    }

Likewise.

And another one in hw/loongarch/virt.c:

    dev = qdev_new(TYPE_PLATFORM_BUS_DEVICE);
    dev->id = g_strdup(TYPE_PLATFORM_BUS_DEVICE);

Likewise.

And another one in hw/pci-host/astro.c:

    dev = qdev_new(TYPE_ELROY_PCI_HOST_BRIDGE);
    dev->id = g_strdup_printf("elroy%d", num);

Likewise.

And another one in hw/ppc/e500.c:

    dev = qdev_new(TYPE_PLATFORM_BUS_DEVICE);
    dev->id = g_strdup(TYPE_PLATFORM_BUS_DEVICE);

Likewise.

And another one in hw/riscv/device-common.c:

    dev = qdev_new(TYPE_PLATFORM_BUS_DEVICE);
    dev->id = g_strdup(TYPE_PLATFORM_BUS_DEVICE);

Likewise.

And another two in hw/sh4/sh7750.c:

    dev = qdev_new(TYPE_SH_SERIAL);
    dev->id = g_strdup("sci");
    [...]
    dev = qdev_new(TYPE_SH_SERIAL);
    dev->id = g_strdup("scif");

Likewise.

And another one in hw/ppc/spapr_vio.c:

    if (!dev->qdev.id) {
        id = spapr_vio_get_dev_name(DEVICE(dev));
        dev->qdev.id = id;
    }

No leak, because of the guard.

And another one in hw/s390x/s390-pci-bus.c:

        if (!dev->id) {
            /* In the case the PCI device does not define an id */
            /* we generate one based on the PCI address         */
            dev->id = g_strdup_printf("auto_%02x:%02x.%01x",
                                      pci_dev_bus_num(pdev),
                                      PCI_SLOT(pdev->devfn),
                                      PCI_FUNC(pdev->devfn));
        }

Likewise.

And another one in hw/riscv/riscv-iommu-pci.c:

    /* Set device id for trace / debug */
    DEVICE(iommu)->id = g_strdup_printf("%02x:%02x.%01x",
        pci_dev_bus_num(dev), PCI_SLOT(dev->devfn), PCI_FUNC(dev->devfn));

I think s->iommu.parent_obj.id is still null here, so no leak, only name
space intrusion.

Thoughts?

