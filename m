Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60950606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 11:54:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=P2i15xbW;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JGZbFNAR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xghOX-0006kt-Ex; Thu, 24 Dec 2026 06:54:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xghOW-0006iP-AZ
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 06:54:04 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xghOT-00020L-Si
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 06:54:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798113241;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=k6HiXolH+zNFYS5M16yQcfTggXNQoj6Imcn922GcFms=;
 b=P2i15xbWCcfezmHg9nBlhe897ZsCNUG+og1pKoV4N04jrPXCYmdM7yXlSTXgAEBMzaDD+o
 qcR2/2Ys2txaPYSvACK3i0JUdYWSvGbMH7VYrzpCTzIFWZnt8f2zqJjHQAyk0aww9TCmWc
 OBAGYpYVJAWOc21P9q/K/kTD7ifGqW4=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-651-J8TUlY_9OQi41rsOpMy5rw-1; Thu, 24 Dec 2026 11:53:59 +0000
X-MC-Unique: J8TUlY_9OQi41rsOpMy5rw-1
X-Mimecast-MFC-AGG-ID: J8TUlY_9OQi41rsOpMy5rw_1798113238
Received: by mail-wm1-f72.google.com with SMTP id
 5b1f17b1804b1-4a17741243eso16523315e9.0
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 03:53:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798113238; x=1798718038; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=k6HiXolH+zNFYS5M16yQcfTggXNQoj6Imcn922GcFms=;
 b=JGZbFNAR00Mz+CCJdZvcQPPcGgdoOMZKZHLWfcV+zPN2OhtpOwBaYTHRCczYPFFTYg
 WywkkyderQznfv0NdNkz1TYTNUlBlsogWh+49Z58E2iQ6QI+HnnWdouqty2/yVMbzi5z
 9pFmrRVt8sI2bGYIdngnUgQKh1n1MtnPYmesiQ8oggwRwg2KBzbBh4VN8vIu8ZERRxLu
 JuUYIjKsR59woGJsezvwoQocmNKVLD+jMkxVy22sIHloGAIHJTxj1MSuC0MlBBC507LU
 ecOwwNfLaY7G+1R++6L8Oo+NL3MjyFjy9k6EA7g9JUHuwwvVrjb4EJkhVEQrdbTuSwIk
 xPaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798113238; x=1798718038;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=k6HiXolH+zNFYS5M16yQcfTggXNQoj6Imcn922GcFms=;
 b=C78Tj1RNirrKyPd4zR2YcsxMlXox3/ioTisoR2E7L9URllB9gCE++YFIiTmk0Ue9DP
 BXVxhNzAg0mN8JK9i22nUY1NMMyqn/eVUqV5y95qHTsQltq/WseNhlbxrdicQf0RFfqy
 qUBnVsiKEZwyHyw8UIZSjfAPuJt+VtxqTnXQ1D8q42bo7WfMGIY0SmcDZtc/M5BQ1BEy
 9VI/vNVE2svsDSJz6mS8+/kYARkKVFNTSrkK9Q8EJeoyBjZo1GK6jIVOlFG13eZ1QW9W
 SFEg8RFaAd2q7LhFjg6nMlkq9sUNwVwCGwIfP//oZTARwovbIYAZZ0cEDTD60Rv55PQF
 BaeQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEj2d/tdSqUiibxFRDSMnyj7xAZblM3x/D9ZWtwyx8CvI3QcncqWDhDwAo6L9ve30c0uoHWok5FtbQB@nongnu.org
X-Gm-Message-State: AB4q+uGePfSAoenLzxwKpcGcyVQoA4bW7EZRYCNaJyIrtefpUqUWd4u3
 cDU5tGisM9YfMXm6jeEenmTxab6lC3ujy93C83OpfVaotMESsPVsoPwPalW4IvwoFzWzeaE8A7p
 aCH+SMKqsSypUdcmzcSqQWIV+T31grpA5XPBEv8TVZJ3VWbrZ8wvLnQKN
X-Gm-Gg: AZFdTZffqLlEvjoS0ySPaUJU6h4mJhQd38H3XX5URnv1tA7ZH24EM/t2EFrY/LBAgt2
 VFEZXFwP52DBFGhZPtsPQCtTN4jutKVKS8WD5dPt/9IVzO6HLdL18fajGQ+LgXw9LS4FxNZsX6U
 cnWMgE0hy/zoNDXt096ZBe7VZOrtG+ohylggUGeBzlPezXvSqCHQm9hJlgk9xZ3rn+hB6R09Lbz
 2B4HovpDdKp/odbLAqYNzqDUh+m8XP8lPadpP43/abpQ0pqYK4diE1OQwe6zLf2ekL2jgOVah/B
 +vY9twN+zW3tpWZuQof1qPVjAXkR/L7rFUQmwifmqRlO6ti9NYHuVUsRCDp09EsozBVQTrIIdIq
 0qOPKNoW8DUREwgJmPwBOIAN7CjrmAYg+vm9dB9BigRxuALA3ECwqRl6G/xoqNrgWT+g/NBs7rV
 XZUnyX1o40haOnRT9+dsF86Kz4Qw==
X-Received: by 2002:a05:600c:4e0c:b0:4bd:d38b:41fb with SMTP id
 5b1f17b1804b1-4bdd38b448cmr145959365e9.30.1798113237968; 
 Thu, 24 Dec 2026 03:53:57 -0800 (PST)
X-Received: by 2002:a05:600c:4e0c:b0:4bd:d38b:41fb with SMTP id
 5b1f17b1804b1-4bdd38b448cmr145959195e9.30.1798113237618; 
 Thu, 24 Dec 2026 03:53:57 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda4ad3e6esm333264995e9.2.2026.12.24.03.53.55
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 24 Dec 2026 03:53:57 -0800 (PST)
Message-ID: <c785b6f3-7a3f-4466-a887-b1199a04c626@redhat.com>
Date: Thu, 24 Dec 2026 12:53:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 00/20] kvm/arm: Introduce a customizable aarch64 KVM
 host model
To: Khushit Shah <khushit.shah@nutanix.com>, Eric Auger <eric.auger@redhat.com>
Cc: "eric.auger.pro@gmail.com" <eric.auger.pro@gmail.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>,
 "qemu-arm@nongnu.org" <qemu-arm@nongnu.org>,
 "peter.maydell@linaro.org" <peter.maydell@linaro.org>,
 Shaju Abraham <shaju.abraham@nutanix.com>,
 "richard.henderson@linaro.org" <richard.henderson@linaro.org>,
 "pbonzini@redhat.com" <pbonzini@redhat.com>,
 "skolothumtho@nvidia.com" <skolothumtho@nvidia.com>,
 "philmd@oss.qualcomm.com" <philmd@oss.qualcomm.com>,
 "armbru@redhat.com" <armbru@redhat.com>, "mbawa@redhat.com"
 <mbawa@redhat.com>, "cohuck@redhat.com" <cohuck@redhat.com>
References: <20261203171020.2594683-1-eric.auger@redhat.com>
 <302CF6BE-E8BE-49C7-B6A2-AB1DB52985A0@nutanix.com>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <302CF6BE-E8BE-49C7-B6A2-AB1DB52985A0@nutanix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=170.10.129.124; envelope-from=eauger@redhat.com;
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Khushit,

On 12/24/26 12:31 PM, Khushit Shah wrote:
>=20
>=20
>> On 3 Dec 2026, at 10:38=E2=80=AFPM, Eric Auger <eric.auger@redhat.com>=
 wrote:
>>
>> !-------------------------------------------------------------------|
>>  CAUTION: External Email
>>
>> |-------------------------------------------------------------------!
>>
>> This series enhances the current host KVM model with capability to
>> set writable ID reg fields.
>>
>> Since v6.7 kernel, KVM/arm allows the userspace to overwrite the value=
s
>> of a subset of ID regs. The list of writable fields continues to grow.=

>> The feature ID range is defined as the AArch64 System register space
>> with op0=3D=3D3, op1=3D=3D{0, 1, 3}, CRn=3D=3D0, CRm=3D=3D{0-7}, op2=3D=
=3D{0-7}.
>>
>> The end goal is to get more flexibility when migrating guests
>> between different host hardware. This series is a prerequisite for
>> aarch64 named vcpu models.
>>
>> QEMU retrieves the writable ID fields from KVM UAPI and
>> match them against a generated description of ID regs and their
>> named fields that stem from AARCHMRS Registers.json file.
>> Current description is based on latest 2026-03 edition.
>> The content of the generated files was compared against kernel
>> linux/arch/arm64/tools/sysreg file. It is not straightforward
>> to have unit tests for python scripts as there are many cases for
>> field extraction.
>>
>> For each writable named field a uint64 property is created
>> following the "SYSREG_<REG>_<FIELD>" naming convention. REG and
>> FIELD names are those described in ARM ARM Reference manual.
>>
>> SYSREG properties are applied at the end of the initialization
>> chain, after legacy composite options (sve, pauth, ...). They
>> do not substitute to them because legacy options do more than
>> just changing the value of ID registers. They may also interact
>> with KVM to init the vcpu with specific features or set some
>> VM capabilities. SYSREG properties just affect the corresponding
>> ID register field. Some checks are performed to make sure their
>> value is not inconsistent with legacy composite options.
>>
>> The list of SYSREG properties can be retrieved through the qmp
>> monitor using query-cpu-model-expansion. They return the current
>> value for the corresponding field. The qmp command also allows to
>> test  setting new values. In static mode, they are tested at qemu
>> level only, against field length, arch enum values if any and
>> consistency with legacy composite options. With full expansion,
>> the values are tested against KVM using a scratch vcpu initialized
>> with the right legacy composite property values.
>>
>> Connie & Eric
>>
>> This series can be found at:
>> https://urldefense.proofpoint.com/v2/url?u=3Dhttps-3A__github.com_eaug=
er_qemu_tree_arm-2Dcpu-2Dmodel-2Dv11&d=3DDwIDAg&c=3Ds883GpUCOChKOHiocYtGc=
g&r=3DPGWMyignA0NiDmTlyP7vOTHozBws_VN86yrVmSMkBp0&m=3DvKZgRGCE9pPJYwhPBrJ=
8Wj96Jrd4ElwIB6JGO1u-Tt4fPazug2k1wRG--qilGM2r&s=3Ds7njRZYpMxKdCzJNHMqfW6x=
HjDoo5VgerStpDb1f6CQ&e=3D=20
>>
>> History:
>> --------
>> v10 -> v11:
>> - rebase on top of v11.2 since some prerequisite patches
>>  landed there
>> - cpu->isar.idregs are no more initialized from max scratch
>>  vcpu and they reflect the values from the vcpu initialized
>>  with the proper vcpu init features.
>> - kvm_arm_override_idreg_field replaced by kvm_arm_set_idreg_field
>>  which takes a vcpu directly and returns the applied value (re-read)
>> - reordering of getter and setter
>> - we do not hide non yet writable props that are known to conflict
>>  with legacy composite options
>> - removal of writable-only stuff because it does not belong to
>>  that series and anyway supporting props for non writable fields
>>  requires other setters
>>
>> v9 -> v10:
>> addressed all Khushit's comments/suggestions. Here is the
>> list of main changes.
>>
>> - MIDR, REVIDIR, MPIDR storage move (this may be sent as a
>>  separate prerequisite series)
>> - rebase on demux register handler that has just landed
>>  - update the json extractor accordingly
>> - Generate conditional enum values
>> - reorganize script patches to have the generated header
>>  in the same patch which is much easier to maintain
>> - New macro to encode arch enum value and ValueRanges which
>>  gives a much more compact header. Also enabled to remove
>>  check-patch error
>> - Put a maximum of code in cpu64.c instead of kvm.c to
>>  pave the way for other acceleration support. Also
>>  changed the consistency check handling by skipping potential
>>  new props that are known to collide with legacy composite options
>> - add writable_only param to pave the way for exposing all fields
>>  as props
>> - fixes in the qmp expansion code
>>
>>
>> Cornelia Huck (3):
>>  target/arm/kvm: Retrieve writable ID reg map
>>  arm-qmp-cmds: introspection for ID register props
>>  arm/cpu-features: Document ID reg properties
>>
>> Eric Auger (16):
>>  target/arm/cpu-sysregs.h.inc: Update with automatic generation
>>  arm/cpu: Add infra to handle generated ID register definitions
>>  target/arm/cpu-idregs.h.inc: Generate with script
>>  target/arm/cpu-idregs.h.inc: Generate enum values
>>  target/arm/cpu-idregs.h.inc: Generate reserved fields
>>  target/arm/cpu-features.h: Remove SEBEP and TME
>>  arm/kvm: Sync isar.idregs[] with all writable host ID regs on vcpu
>>    init
>>  target/arm/cpu64: Add properties for writable IDReg fields
>>  target/arm/kvm: Implement SYSREG property getter
>>  target/arm/cpu64: Introduce arm_cpu_apply_sysreg_props
>>  target/arm/kvm: Introduce kvm_arm_set_idreg_field helper
>>  target/arm/kvm: Apply SYSREG props
>>  target/arm/kvm: Add consistency checking for SYSREG props
>>  target/arm/kvm: Implement SYSREG property setter
> Hi,=20
>=20
> I suggest changing the commit order to maybe something like:
>=20
> target/arm/cpu64: Add properties for writable IDReg fields
> target/arm/kvm: Implement SYSREG property getter
> target/arm/kvm: Implement SYSREG property setter
the fact the setter was implemented at the end of the series was done on =
purpose.
This unleashes the functionality once everything is ready.

Thanks

Eric

> target/arm/kvm: Add consistency checking for SYSREG props
> target/arm/cpu64: Introduce arm_cpu_apply_sysreg_props
> target/arm/kvm: Introduce kvm_arm_set_idreg_field helper
> target/arm/kvm: Apply SYSREG props
>=20
> It was a little difficult to follow the current order.
>=20
> Thanks,
> Khushit
>>  target/arm/cpu64: Add helper to test SYSREG props against a scratch
>>    vcpu
>>  target/arm/kvm: Introduce kvm_arm_create_init_scratch_vcpu()
>>
>> Shaju Abraham (1):
>>  target/arm/cpu_idregs: Generate tables for Arm64 ID registers and
>>    fields
>>
>> docs/system/arm/cpu-features.rst              |  111 +-
>> target/arm/cpu-features.h                     |    2 -
>> target/arm/cpu-idregs.h                       |   78 +
>> target/arm/cpu.h                              |    7 +-
>> target/arm/kvm_arm.h                          |   22 +-
>> target/arm/cpu-idregs.h.inc                   | 1549 +++++++++++++++++=

>> target/arm/cpu-sysregs.h.inc                  |   10 +
>> target/arm/arm-qmp-cmds.c                     |  160 +-
>> target/arm/cpu-idregs.c                       |   93 +
>> target/arm/cpu.c                              |    5 +-
>> target/arm/cpu64.c                            |  324 ++++
>> target/arm/kvm-stub.c                         |   16 +
>> target/arm/kvm.c                              |  208 ++-
>> scripts/aarch64_sysreg_helpers.py             |  118 ++
>> .../update-aarch64-cpu-sysreg-properties.py   |  331 ++++
>> scripts/update-aarch64-cpu-sysregs-header.py  |   59 +
>> target/arm/meson.build                        |    1 +
>> target/arm/trace-events                       |    9 +
>> 18 files changed, 3069 insertions(+), 34 deletions(-)
>> create mode 100644 target/arm/cpu-idregs.h
>> create mode 100644 target/arm/cpu-idregs.h.inc
>> create mode 100644 target/arm/cpu-idregs.c
>> create mode 100644 scripts/aarch64_sysreg_helpers.py
>> create mode 100644 scripts/update-aarch64-cpu-sysreg-properties.py
>> create mode 100755 scripts/update-aarch64-cpu-sysregs-header.py
>>
>> --=20
>> 2.56.1
>>
>=20


