Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AC59606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 25 Dec 2026 06:46:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=dApaeFkx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgz3D-0003Gy-HJ; Fri, 25 Dec 2026 01:45:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <qingwei.hu@bytedance.com>)
 id 1xgz35-0003B7-0o
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 01:45:08 -0500
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <qingwei.hu@bytedance.com>)
 id 1xgz30-0000P7-96
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 01:45:06 -0500
Received: by mail-pl1-x630.google.com with SMTP id
 d9443c01a7336-2f712c0186cso20629485ad.3
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 22:44:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=bytedance.com; s=google; t=1798181093; x=1798785893; darn=nongnu.org;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:content-type:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=KvuH74KUF6/CQkYVYvKaqdAv0er3gAqzylK+SGcpFYw=;
 b=dApaeFkx4AkyvA98kusY1n8a0B53TOD93rKOmbvvTrGGK8zpsqClPztI+HTo5sU/ku
 zQgRr98Z33S4kVV2s9ntYpUYh9O/GQqLzu6f9N3Enq65WefJbhcL7KqlftwpENcdl4++
 VKuWQM3Cp9+AuviEZ4sFYqAyGpgwjJLncUozPNRqogdrcaAKINQBIQQDsPoN5AQuL5q+
 f9xGCLQGU30yUO6SNhyb2nOxsknTQrmPvhjQ7DPba3iy8FnQF70Awil+EXQ8I1QfIkDa
 QOhB71roHEAneHIptJoVXzaSb+RKL+lmN/zeLgp1AE6OZJu53jy74xex681qtH8ptgsW
 ue0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798181093; x=1798785893;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=KvuH74KUF6/CQkYVYvKaqdAv0er3gAqzylK+SGcpFYw=;
 b=wzf3HXEDxIOAb9TLXVgL9XJdWS+IH4ewRW0jslzgS90F39xddMdBYOarBpU3MFXogC
 /wS+lqpTeGQviCkH6QqtsWR7bm8Ezl1YkhLjSLiecAxSJ22pON+rSksJzv4tEgaFkyjM
 KyFenp06QIrdGz6e7bUn0gc5l/5ddasTdyEOP28BZAsZBLYINLqWRX8pG9jKUMn+RqhV
 EFYbUx5+rImA/4IBsmiO7tPDMl+N4ojcHMLDdKP9Cq66sIOlW8eCxt4LZ60EbyrRex7I
 io9HZxjv993rY6gOtPyzZOh5p8og5MSSMWWhmhfbFOYEEL+su593biRHadXOR1xlaTA0
 IvrA==
X-Gm-Message-State: AB4q+uFwHCX/+pLrn6LhSweEed6yih/6TVFehh6zVZQulAhSuoYl1udU
 XV9q9VRV0Ry/W1O+KPKgZnBeGL5JspSVQWgWrYqnDt1aB4lj+kpHrFt/W++lkhrgghU=
X-Gm-Gg: AZFdTZdbce9Xtp3YJIHw3EFIqi9/Wcf2cis4ojrsFXi/TUSZo//nNejMZJoOyJWXM3h
 SVso1o/ttZRYkaZY3ZlanSKqIdj5bekfBGrHQB5lOYqy3LSiUcyg6JvFfd39JRZjl9qZyCNscMF
 10Za9+qCzVh3p8GDMu01pJO77NFfEYMUR/0uuUUa5oMT8KFNxsUDCMIklRPz0qzgGqIOuzs8V9a
 qb+I+94TpzGm3maZrkZ7bqvfqKy3JdJreWgSz8SkDhxP4ok12/HGZiZvSlLN/yybbRV78z5piCm
 K3MU/o468WHgIAm78lBWqFOtT7JLMYhj5Uri7JpC7wLNfUjtUJb065KmhU/BuJC7eVqeN9Mzd/Z
 CcZarpvksKJvHE0LTUyaBQXNS0RkGmiCVNk2WXJQxKL5P73+cdeaFTI/v/rx7OWcFsWKBQ9j4Mn
 LJ/NbALDWV046Sa6oXz2H66vdPcKe3Bj2DeZ8z2tfJdn8LwvrKxoDi7EbC/NTy2Ytb1UFriBAhg
 VadZV3dOKa4z192ybsO9E8VVVmhNi7PgHZNCs+dw46M2Y1I/Cwp3e2EtFRaA95r5KTHG5D9GKRs
 qlv1l1I6ExmOL/8GuhCzL1OJ4/t6k/CGpO16+ZM3eY+fUq577L3XNQMDxkeamVZ0PHOcJyvzWL6
 ZVYou
X-Received: by 2002:a17:902:e84b:b0:2e9:5714:608b with SMTP id
 d9443c01a7336-2f7722c9b9dmr103665075ad.34.1798181092529; 
 Thu, 24 Dec 2026 22:44:52 -0800 (PST)
Received: from smtpclient.apple ([203.208.167.151])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a52d22fsm126335795ad.75.2026.12.24.22.44.48
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Thu, 24 Dec 2026 22:44:52 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.300.41.1.7\))
Subject: Re: [External] [PATCH 1/3] hw/riscv/virt: Add device memory region
 support
From: Qingwei Hu <qingwei.hu@bytedance.com>
In-Reply-To: <d3054602-29a5-4958-93ec-8244bfc2da68@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 14:44:26 +0800
Cc: qemu-devel@nongnu.org, qemu-riscv@nongnu.org, palmer@dabbelt.com,
 alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 david@kernel.org, mst@redhat.com, pbonzini@redhat.com
Content-Transfer-Encoding: quoted-printable
Message-Id: <85F8A8D6-2C07-4D43-9DF2-C10E2B8BECA9@bytedance.com>
References: <cover.1798018851.git.qingwei.hu@bytedance.com>
 <4a47d1acd65839f33b2ae4c7de58dd8479ecf89e.1798018851.git.qingwei.hu@bytedance.com>
 <d3054602-29a5-4958-93ec-8244bfc2da68@oss.qualcomm.com>
To: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
X-Mailer: Apple Mail (2.3864.300.41.1.7)
Received-SPF: pass client-ip=2607:f8b0:4864:20::630;
 envelope-from=qingwei.hu@bytedance.com; helo=mail-pl1-x630.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Daniel,

> On Dec 24, 2026, at 21:16, Daniel Henrique Barboza =
<daniel.barboza@oss.qualcomm.com> wrote:
>=20
>=20
>=20
> On 12/23/2026 7:04 AM, Qingwei Hu wrote:
>> Reserve space for memory devices above DRAM on RV64. Calculate the
>> 1 GiB-aligned base and the size in virt_get_device_memory_range(),
>> including 1 GiB of alignment space per slot as on PC.
>> Have virt_init_device_memory() validate the RAM and device memory
>> ranges and return the end of memory. Account for slot padding and
>> base alignment when checking the limit. On RV64, reserve space for
>> the high PCIe MMIO window within the 56-bit physical address space
>> and align the window above the returned end address.
>> AI-used-for: code
>> Signed-off-by: Qingwei Hu <qingwei.hu@bytedance.com>
>> ---
>=20
> LGTM overall.  A few nits:
>=20
>=20
>>  hw/riscv/Kconfig |  1 +
>>  hw/riscv/virt.c  | 60 =
++++++++++++++++++++++++++++++++++++++++++++----
>>  2 files changed, 57 insertions(+), 4 deletions(-)
>> diff --git a/hw/riscv/Kconfig b/hw/riscv/Kconfig
>> index ccdd27d250..8046745f79 100644
>> --- a/hw/riscv/Kconfig
>> +++ b/hw/riscv/Kconfig
>> @@ -56,6 +56,7 @@ config RISCV_VIRT
>>      select DEVICE_TREE
>>      select RISCV_NUMA
>>      select GOLDFISH_RTC
>> +    select MEM_DEVICE
>>      select PCI
>>      select PCI_EXPRESS_GENERIC_BRIDGE
>>      select PFLASH_CFI01
>> diff --git a/hw/riscv/virt.c b/hw/riscv/virt.c
>> index ca4d5bc05b..4a61e1be5b 100644
>> --- a/hw/riscv/virt.c
>> +++ b/hw/riscv/virt.c
>> @@ -19,6 +19,7 @@
>>   */
>>    #include "qemu/osdep.h"
>> +#include "qemu/bitops.h"
>>  #include "qemu/units.h"
>>  #include "qemu/error-report.h"
>>  #include "qemu/guest-random.h"
>> @@ -57,6 +58,7 @@
>>  #include "hw/pci/pci.h"
>>  #include "hw/pci-host/gpex.h"
>>  #include "hw/display/ramfb.h"
>> +#include "hw/acpi/acpi.h"
>>  #include "hw/acpi/aml-build.h"
>>  #include "qapi/qapi-type-infos-common.h"
>>  #include "hw/virtio/virtio-iommu.h"
>> @@ -715,6 +717,55 @@ static void virt_machine_done(Notifier =
*notifier, void *data)
>>      }
>>  }
>>  +static void virt_get_device_memory_range(RISCVVirtState *s,
>> +                                         hwaddr *devmem_base,
>> +                                         ram_addr_t *devmem_size)
>=20
> I suggest changing the function to use a MachineState *ms instead of =
RISCVVIRTState,
> while adding a new 'hwaddr ram_base' parameter to get the =
s->memmap[VIRT_DRAM].base
> val.  It makes the code generic enough to be reused later by other =
machines.

I=E2=80=99ll make the change in v2.

>=20
>=20
>> +{
>> +    MachineState *ms =3D MACHINE(s);
>> +    ram_addr_t size;
>> +    hwaddr addr;
>> +
>> +    size =3D ms->maxram_size - ms->ram_size;
>> +    addr =3D ROUND_UP(s->memmap[VIRT_DRAM].base + ms->ram_size, =
GiB);
>> +
>> +    /* Allow for up to 1 GiB alignment per memory slot. */
>> +    size +=3D ms->ram_slots * GiB;
>> +
>> +    *devmem_base =3D addr;
>> +    *devmem_size =3D size;
>> +}
>> +
>> +static hwaddr virt_init_device_memory(RISCVVirtState *s, hwaddr =
mem_limit)
>> +{
>> +    MachineState *ms =3D MACHINE(s);
>> +    const hwaddr ram_base =3D s->memmap[VIRT_DRAM].base;
>> +    hwaddr devmem_base;
>> +    ram_addr_t devmem_size;
>> +
>> +    if (MAX(ms->ram_size, ms->maxram_size) > mem_limit - ram_base) {
>> +        error_report("maxmem leaves no room for high PCIe MMIO");
>> +        exit(EXIT_FAILURE);
>> +    }
>> +    if (ms->maxram_size <=3D ms->ram_size) {
>> +        return ram_base + ms->ram_size;
>> +    }
>=20
>=20
> I am not aware of any case where ms->maxram_size will be smaller than =
ms->ram_size.
> Care to give an example?

Here's an example that maxram_size can be smaller than ram_size:

qemu-system-riscv64 \
    -machine virt,memory-backend=3Dram0 \
    -object memory-backend-ram,id=3Dram0,size=3D1G \
    -m slots=3D1,maxmem=3D512M \
    -S -bios none -nodefaults -display none -qmp stdio

In this case, machine_set_mem() sets maxram_size to 512 MiB. Later,
qemu_resolve_machine_memdev() sets ram_size to 1 GiB, while maxram_size
remains at 512 MiB.

This can also happen when the -m option is omitted entirely.

I'd prefer to keep the current checks to account for this case and avoid
an unsigned underflow in maxram_size - ram_size when calculating the =
device
memory size.

Would you prefer to keep these defensive checks or fix the underlying =
issue
in the generic memory initialization code?

>=20
>> +
>> +    if (ms->ram_slots > ACPI_MAX_RAM_SLOTS) {
>> +        error_report("Unsupported number of memory slots: %" PRIu64
>> +                     " (maximum: %d)", ms->ram_slots, =
ACPI_MAX_RAM_SLOTS);
>> +        exit(EXIT_FAILURE);
>> +    }
>> +
>> +    virt_get_device_memory_range(s, &devmem_base, &devmem_size);
>> +    if (devmem_size > mem_limit - devmem_base) {
>> +        error_report("maxmem and slots leave no room for high PCIe =
MMIO");
>> +        exit(EXIT_FAILURE);
>> +    }
>> +
>> +    machine_memory_devices_init(ms, devmem_base, devmem_size);
>> +    return devmem_base + devmem_size;
>> +}
>> +
>>  static void virt_machine_init(MachineState *machine)
>>  {
>>      RISCVVirtState *s =3D RISCV_VIRT_MACHINE(machine);
>> @@ -877,11 +928,12 @@ static void virt_machine_init(MachineState =
*machine)
>>          virt_high_pcie_memmap.base =3D VIRT32_HIGH_PCIE_MMIO_BASE;
>>          virt_high_pcie_memmap.size =3D VIRT32_HIGH_PCIE_MMIO_SIZE;
>>      } else {
>> +        const hwaddr mem_limit =3D BIT_ULL(56) - =
VIRT64_HIGH_PCIE_MMIO_SIZE;
>=20
> Instead of BIT_ULL(56) please add a macro with a meaningful name.

I=E2=80=99ll make the change in v2.

>=20
>=20
> Thanks,
> Daniel
>> +        hwaddr mem_end =3D virt_init_device_memory(s, mem_limit);
>> +
>>          virt_high_pcie_memmap.size =3D VIRT64_HIGH_PCIE_MMIO_SIZE;
>> -        virt_high_pcie_memmap.base =3D s->memmap[VIRT_DRAM].base +
>> -                                     machine->ram_size;
>> -        virt_high_pcie_memmap.base =3D
>> -            ROUND_UP(virt_high_pcie_memmap.base, =
virt_high_pcie_memmap.size);
>> +        virt_high_pcie_memmap.base =3D ROUND_UP(mem_end,
>> +                                              =
VIRT64_HIGH_PCIE_MMIO_SIZE);
>>      }
>>        /* register system main memory (actual RAM) */

Thanks,
Qingwei




