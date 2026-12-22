Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D237F606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 16:06:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QCdWAnlJ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=iaae44dv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg2NT-0002DZ-P3; Tue, 22 Dec 2026 11:06:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xg2NR-0002D1-Rv
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 11:06:14 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xg2NJ-0006yF-BA
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 11:06:11 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797955563;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=V9JvSuqLNQy5C3AWOe1nfHlu0SxL57agDZjioUi4Wpo=;
 b=QCdWAnlJKJp6Fvtdq9orXRgXvilHsJBUyPSZ9CMVDQ8/M10i/Y++KLWAIdPZ/DtCZgMxFc
 G/Y8qPL3oOZskJxMeMCX6IRTH5hoIhuK4VqJVpKj8mKe0aFdOIb7xp8PvlBDveiW7yu74r
 9EJ2/Gnz428Q40LU3JKGbluKGGZW2l8=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-654-f7yepBk_MGCRyeozrGuDog-1; Tue, 22 Dec 2026 16:05:59 +0000
X-MC-Unique: f7yepBk_MGCRyeozrGuDog-1
X-Mimecast-MFC-AGG-ID: f7yepBk_MGCRyeozrGuDog_1797955559
Received: by mail-wm1-f70.google.com with SMTP id
 5b1f17b1804b1-4bb69d84053so8667505e9.0
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 08:05:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797955558; x=1798560358; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=V9JvSuqLNQy5C3AWOe1nfHlu0SxL57agDZjioUi4Wpo=;
 b=iaae44dvsJ5F5aebY69shB/FtaGqzzHNVGSxL5mljt9r0Srck9zcxiqHQXn23dpWfv
 N1KeKhTrOz0lRhWJNnlC8hZbYMUa/lBF6Sy3WThT4aCJqbhr70uZ0ACTbqJ24L6QdKqj
 bsys9t0qUt/+DU8RFTV3j9HBqEXTxgyyNTh8FhIn5uYA1KkeWEo7e+tuSZ2LDV0KSIA7
 R0iDUaGBlQIWtfvgBxr70sh2ZB8EwnAWYe96zuE4vqoVciBoPiWZI+SCBCqD+AeIGGbX
 mD+XHVmdEw3DdzTbU3/n7PbiW8m6kggUO1nk0CBK0Pt/BuxHO3nwMUOaHgqTQLKBKjnk
 hFTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797955558; x=1798560358;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=V9JvSuqLNQy5C3AWOe1nfHlu0SxL57agDZjioUi4Wpo=;
 b=k7RFb7xpXb1CNaqDx9lW9YOFZWGWiLbT1dKKytYURCghz3381oDClRrGmSX7HwwxVK
 md2WTVnGqvtTDZDo7tIDsETvYhRuF1xpxIEvEdWAVSusQc/HEIcM2O+WijaaHIjCbapV
 qZsX8ZC5ClnBdMes/MA/o4yztoIuEg7Jaj+3kmmCVA0UIIukiqBFa/yOzVgvYmOfRHJB
 +NqUd6sGFlEVyejNvfR/R6uL3SEVrI/aZ78PGBxo+eM/3qescTuvR+GvzA5S8YjDjIhU
 xPgWtTVhO29vRktATaFXbEMoFpjPQ2LpHUdmAmO4h3v9Fzc23wP2hMoljsAaM+ibNrjW
 4Prw==
X-Forwarded-Encrypted: i=1;
 AL+hErEil7zOJfGFKU1r9uq9fgMkda7j3q0KO7XYZV5baF7P+gpwSMFFGW/NTgYY+tluBn8xU+4pidP3ZXdJ@nongnu.org
X-Gm-Message-State: AB4q+uGIrQz1QdlA7sivbrZaODY1TfQRuLozXtKkyANH5hnWnevG/EjH
 N1E6OnI4Z5Ok4zb5MBiQyM5WZBaxrPEwe+WVvWLOI3m4FmfwhnWfiHQWyU90cHRNwnx3E9LcRGi
 RBcGnn4YDW+rWZvBmngY2WH1zDHBG54+88mTe0Ef3RtimHPwt3H4P4NI6
X-Gm-Gg: AZFdTZcZZDRAFPB1aHLGPuYgsTX09Vs9kFhjFzfg9mgsNdp3HrUmh0TgFeA5Ns496pU
 93cu2vZOC/cSwoZktkj/qADn2slXm3OwrKL7zRoEiYHCDF4uOF3x3gNmuh0ZnrcUES8gEIbB/at
 l+C8N/+3XgcJpMYww80V4HP0IpShb0j43RocfQS1KuYIu9T1g1jisicRoy3gb8T5IFtF8wOZ/4U
 Ezy9/YWoy/oQd/O4dKuusNiWYQtqDxNEQtLIluMFD8PEKCvjWznhlkmmI/QTk7iSJbLxW465Lqu
 2mo8JN1w70DEn2eyPS9wASZnYoEQBhU062Ivd/2VwapBWxbYipvzAdjdvV2kCto6079LApl8Bqc
 c/TNsf82abB7CRMZv2gYZjHGkYc126NYvLxOs2Fgv8oCwoTggmyuOBLu8Eov8oin83pgjaoANCn
 WNp5b5/Qn+hI4Zp1CJPoDh/gDeaQ4=
X-Received: by 2002:a05:600c:3ba7:b0:4bd:c227:dea0 with SMTP id
 5b1f17b1804b1-4bdcf8b92e8mr51297685e9.10.1797955558495; 
 Tue, 22 Dec 2026 08:05:58 -0800 (PST)
X-Received: by 2002:a05:600c:3ba7:b0:4bd:c227:dea0 with SMTP id
 5b1f17b1804b1-4bdcf8b92e8mr51297145e9.10.1797955558037; 
 Tue, 22 Dec 2026 08:05:58 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee238c2f9sm25441504f8f.57.2026.12.22.08.05.56
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 08:05:57 -0800 (PST)
Message-ID: <f7fefe7c-6704-4981-b06b-bbb351f9b540@redhat.com>
Date: Tue, 22 Dec 2026 17:05:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 00/20] kvm/arm: Introduce a customizable aarch64 KVM
 host model
To: Khushit Shah <khushit.shah@nutanix.com>,
 Eric Auger <eric.auger@redhat.com>,
 "peter.maydell@linaro.org" <peter.maydell@linaro.org>,
 "richard.henderson@linaro.org" <richard.henderson@linaro.org>
Cc: "eric.auger.pro@gmail.com" <eric.auger.pro@gmail.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>,
 "qemu-arm@nongnu.org" <qemu-arm@nongnu.org>,
 Shaju Abraham <shaju.abraham@nutanix.com>,
 "pbonzini@redhat.com" <pbonzini@redhat.com>,
 "skolothumtho@nvidia.com" <skolothumtho@nvidia.com>,
 "philmd@oss.qualcomm.com" <philmd@oss.qualcomm.com>,
 "armbru@redhat.com" <armbru@redhat.com>, "mbawa@redhat.com"
 <mbawa@redhat.com>, "cohuck@redhat.com" <cohuck@redhat.com>
References: <20261203171020.2594683-1-eric.auger@redhat.com>
 <1AC3E9C1-279F-404A-8282-A23D5A13B4B0@nutanix.com>
 <45cf5f3e-7203-4bcc-a512-b8631b43749f@redhat.com>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <45cf5f3e-7203-4bcc-a512-b8631b43749f@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -38
X-Spam_score: -3.9
X-Spam_bar: ---
X-Spam_report: (-3.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.106,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/21/26 3:38 PM, Eric Auger wrote:
> Hi Khushit,
>=20
> On 12/21/26 11:51 AM, Khushit Shah wrote:
>>
>>
>>> On 3 Dec 2026, at 10:38=E2=80=AFPM, Eric Auger <eric.auger@redhat.com=
> wrote:
>>>
>>> !-------------------------------------------------------------------|=

>>>  CAUTION: External Email
>>>
>>> |-------------------------------------------------------------------!=

>>>
>>> This series enhances the current host KVM model with capability to
>>> set writable ID reg fields.
>>>
>>> Since v6.7 kernel, KVM/arm allows the userspace to overwrite the valu=
es
>>> of a subset of ID regs. The list of writable fields continues to grow=
=2E
>>> The feature ID range is defined as the AArch64 System register space
>>> with op0=3D=3D3, op1=3D=3D{0, 1, 3}, CRn=3D=3D0, CRm=3D=3D{0-7}, op2=3D=
=3D{0-7}.
>>>
>>> The end goal is to get more flexibility when migrating guests
>>> between different host hardware. This series is a prerequisite for
>>> aarch64 named vcpu models.
>>>
>>> QEMU retrieves the writable ID fields from KVM UAPI and
>>> match them against a generated description of ID regs and their
>>> named fields that stem from AARCHMRS Registers.json file.
>>> Current description is based on latest 2026-03 edition.
>>> The content of the generated files was compared against kernel
>>> linux/arch/arm64/tools/sysreg file. It is not straightforward
>>> to have unit tests for python scripts as there are many cases for
>>> field extraction.
>>>
>>> For each writable named field a uint64 property is created
>>> following the "SYSREG_<REG>_<FIELD>" naming convention. REG and
>>> FIELD names are those described in ARM ARM Reference manual.
>>>
>>
>> Hi,
>>
>> I would like to start a discussion on whether we should introduce only=

>> writable properties, or both writable and non-writable properties.
>>
>> I believe properties for all fields should be exposed, for the
>> following reasons:
>>
>> - These properties give us the host-exposed values for those fields,
>>   which is required for the end goal of this series (which I assume is=

>>   to enable migration across similar hosts, such as across kernel
>>   versions). Without verifying the complete ID register view exposed
>>   to the guest, I am not sure how that can be accomplished.
> wrt that argument, the question is do we want people to migrate between=
 different HW with the host model or do we encourage them to use named vc=
pu models instead?
> Some background:=20
>=20
> Enhancing the host model with SYSREG capabilities was motivated by brin=
ging an infrastructure to tweak what is tweakable and understand what is =
tweakable.=20
> Historically we have had a lot of pain understanding what was blocking =
when migrating between different hosts. Then we added useful traces about=
 blocking idregs and with latest qemu you now have the list of blocking r=
egs and this series brings the capability to understand whether they are =
tweakable and overwrite them.=20
>=20
> Effectively it does not allow to read all IDREG values and I understand=
 this is a problem for getting the full picture, which is currently targe=
ted by the named vcpu models.
>=20
> Personally I am fine with both solutions but I would like to collect ot=
her feedbacks before adding more bits in this series which already lacks =
reviews.
>=20
> If we expose all IDREG fields, then we need to incorporate your "[RFC P=
ATCH v5 19/21] qmp: add query-cpu-props-info command" in this series beca=
use we must provide a way to understand what is writable (currently this =
is achieved by exposing only what is writable). =20
>=20
> At the moment I counted 410 writable ID reg fields versus 449 in total.=
=20

As reported by Khushit, those figures are actually for named vcpu models =
which expose most of all ID reg fields except a few of them (CLDIR_EL1, C=
CSIDR1/2_EL1, GMID_EL1, MPIDR_EL1, SMIDR_EL1, GIC, ...). Sorry for the no=
ise.

As of now host model exposes 158 writable fields through SYSREG_* props, =
out of 449 named fields.

Thanks

Eric


>> - For named CPU models, we need properties for all fields to define
>>   the full ID register view. It would be inconsistent to expose these
>>   properties for named CPU models but not for the host model.
> Well I don't know whether it is inconsistent. Those are different model=
s. Nevertheless I checked on x86 and it seems named vcpu models and x86 h=
ost do have the same props which goes in favour of unification> - No extr=
a verification effort is needed, as KVM will reject any
>>   unsupported value anyway.
>> - Some fields are not writable, but their values are determined by
>>   vCPU init flags (sve, pauth, ...). Not exposing these fields would
>>   require separate non-SYSREG properties for each of them.
> agreed. But that's again another feature we add the prereq series and I=
 would like to collect more reviews/opinions about it because it makes th=
e coexistence of both legacy composite options and SYSREG props more comp=
lex and besides you I did not receive much feedback about the preferred s=
trategy.
>=20
> Peter, Richard, any opinion?
>=20
> Thanks
>=20
> Eric>=20
>> I=E2=80=99d love to hear your thoughts on this.
>>
>> Thanks,
>> Khushit
>>
>>> SYSREG properties are applied at the end of the initialization
>>> chain, after legacy composite options (sve, pauth, ...). They
>>> do not substitute to them because legacy options do more than
>>> just changing the value of ID registers. They may also interact
>>> with KVM to init the vcpu with specific features or set some
>>> VM capabilities. SYSREG properties just affect the corresponding
>>> ID register field. Some checks are performed to make sure their
>>> value is not inconsistent with legacy composite options.
>>>
>>> The list of SYSREG properties can be retrieved through the qmp
>>> monitor using query-cpu-model-expansion. They return the current
>>> value for the corresponding field. The qmp command also allows to
>>> test  setting new values. In static mode, they are tested at qemu
>>> level only, against field length, arch enum values if any and
>>> consistency with legacy composite options. With full expansion,
>>> the values are tested against KVM using a scratch vcpu initialized
>>> with the right legacy composite property values.
>>>
>>> Connie & Eric
>>>
>>> This series can be found at:
>>> https://urldefense.proofpoint.com/v2/url?u=3Dhttps-3A__github.com_eau=
ger_qemu_tree_arm-2Dcpu-2Dmodel-2Dv11&d=3DDwIDAg&c=3Ds883GpUCOChKOHiocYtG=
cg&r=3DPGWMyignA0NiDmTlyP7vOTHozBws_VN86yrVmSMkBp0&m=3DvKZgRGCE9pPJYwhPBr=
J8Wj96Jrd4ElwIB6JGO1u-Tt4fPazug2k1wRG--qilGM2r&s=3Ds7njRZYpMxKdCzJNHMqfW6=
xHjDoo5VgerStpDb1f6CQ&e=3D=20
>>>
>>> History:
>>> --------
>>> v10 -> v11:
>>> - rebase on top of v11.2 since some prerequisite patches
>>>  landed there
>>> - cpu->isar.idregs are no more initialized from max scratch
>>>  vcpu and they reflect the values from the vcpu initialized
>>>  with the proper vcpu init features.
>>> - kvm_arm_override_idreg_field replaced by kvm_arm_set_idreg_field
>>>  which takes a vcpu directly and returns the applied value (re-read)
>>> - reordering of getter and setter
>>> - we do not hide non yet writable props that are known to conflict
>>>  with legacy composite options
>>> - removal of writable-only stuff because it does not belong to
>>>  that series and anyway supporting props for non writable fields
>>>  requires other setters
>>>
>>> v9 -> v10:
>>> addressed all Khushit's comments/suggestions. Here is the
>>> list of main changes.
>>>
>>> - MIDR, REVIDIR, MPIDR storage move (this may be sent as a
>>>  separate prerequisite series)
>>> - rebase on demux register handler that has just landed
>>>  - update the json extractor accordingly
>>> - Generate conditional enum values
>>> - reorganize script patches to have the generated header
>>>  in the same patch which is much easier to maintain
>>> - New macro to encode arch enum value and ValueRanges which
>>>  gives a much more compact header. Also enabled to remove
>>>  check-patch error
>>> - Put a maximum of code in cpu64.c instead of kvm.c to
>>>  pave the way for other acceleration support. Also
>>>  changed the consistency check handling by skipping potential
>>>  new props that are known to collide with legacy composite options
>>> - add writable_only param to pave the way for exposing all fields
>>>  as props
>>> - fixes in the qmp expansion code
>>>
>>>
>>> Cornelia Huck (3):
>>>  target/arm/kvm: Retrieve writable ID reg map
>>>  arm-qmp-cmds: introspection for ID register props
>>>  arm/cpu-features: Document ID reg properties
>>>
>>> Eric Auger (16):
>>>  target/arm/cpu-sysregs.h.inc: Update with automatic generation
>>>  arm/cpu: Add infra to handle generated ID register definitions
>>>  target/arm/cpu-idregs.h.inc: Generate with script
>>>  target/arm/cpu-idregs.h.inc: Generate enum values
>>>  target/arm/cpu-idregs.h.inc: Generate reserved fields
>>>  target/arm/cpu-features.h: Remove SEBEP and TME
>>>  arm/kvm: Sync isar.idregs[] with all writable host ID regs on vcpu
>>>    init
>>>  target/arm/cpu64: Add properties for writable IDReg fields
>>>  target/arm/kvm: Implement SYSREG property getter
>>>  target/arm/cpu64: Introduce arm_cpu_apply_sysreg_props
>>>  target/arm/kvm: Introduce kvm_arm_set_idreg_field helper
>>>  target/arm/kvm: Apply SYSREG props
>>>  target/arm/kvm: Add consistency checking for SYSREG props
>>>  target/arm/kvm: Implement SYSREG property setter
>>>  target/arm/cpu64: Add helper to test SYSREG props against a scratch
>>>    vcpu
>>>  target/arm/kvm: Introduce kvm_arm_create_init_scratch_vcpu()
>>>
>>> Shaju Abraham (1):
>>>  target/arm/cpu_idregs: Generate tables for Arm64 ID registers and
>>>    fields
>>>
>>> docs/system/arm/cpu-features.rst              |  111 +-
>>> target/arm/cpu-features.h                     |    2 -
>>> target/arm/cpu-idregs.h                       |   78 +
>>> target/arm/cpu.h                              |    7 +-
>>> target/arm/kvm_arm.h                          |   22 +-
>>> target/arm/cpu-idregs.h.inc                   | 1549 ++++++++++++++++=
+
>>> target/arm/cpu-sysregs.h.inc                  |   10 +
>>> target/arm/arm-qmp-cmds.c                     |  160 +-
>>> target/arm/cpu-idregs.c                       |   93 +
>>> target/arm/cpu.c                              |    5 +-
>>> target/arm/cpu64.c                            |  324 ++++
>>> target/arm/kvm-stub.c                         |   16 +
>>> target/arm/kvm.c                              |  208 ++-
>>> scripts/aarch64_sysreg_helpers.py             |  118 ++
>>> .../update-aarch64-cpu-sysreg-properties.py   |  331 ++++
>>> scripts/update-aarch64-cpu-sysregs-header.py  |   59 +
>>> target/arm/meson.build                        |    1 +
>>> target/arm/trace-events                       |    9 +
>>> 18 files changed, 3069 insertions(+), 34 deletions(-)
>>> create mode 100644 target/arm/cpu-idregs.h
>>> create mode 100644 target/arm/cpu-idregs.h.inc
>>> create mode 100644 target/arm/cpu-idregs.c
>>> create mode 100644 scripts/aarch64_sysreg_helpers.py
>>> create mode 100644 scripts/update-aarch64-cpu-sysreg-properties.py
>>> create mode 100755 scripts/update-aarch64-cpu-sysregs-header.py
>>>
>>> --=20
>>> 2.56.1
>>>
>>
>=20


