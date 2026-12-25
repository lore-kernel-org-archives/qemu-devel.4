Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E79A5606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 25 Dec 2026 11:05:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unpredictable.fr header.i=@unpredictable.fr header.a=rsa-sha256 header.s=sig1 header.b=ueWqFUT9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xh36Z-0004Vy-DB; Fri, 25 Dec 2026 06:04:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xh36V-0004VR-WA
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 06:04:56 -0500
Received: from mr-2001a-snip6-2.eps.apple.com ([2a01:b747:3000:200::c]
 helo=outbound.mr.icloud.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xh36U-0007kS-Gt
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 06:04:55 -0500
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-west-2a-20-percent-0 (Postfix) with ESMTPS id
 A6D9A180028C; Fri, 25 Dec 2026 11:04:42 +0000 (UTC)
X-ICL-RepId: 01a2acdf-de95-7413-ac6e-daf6a5cd3205
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unpredictable.fr;
 s=sig1; t=1798196685; x=1829732685;
 bh=FQ5NQvER+LD/7J3oNwdA2+fGaquJf6sgSHkudxwM+d8=;
 h=Content-Type:Mime-Version:Subject:From:Date:Message-Id:To:x-icloud-hme;
 b=ueWqFUT9kQEbP/5oQCAkltA+kv7zHcoYGzbMMyUZV2WJXqP1hc+HQi9OwyiF+JB4X73NGdUi1lPnJ/phurFp12G5MyPtuyf0VEoAEnsIjenBC5Vs1mz2suq1I38mDbxuyx7KxFwZCW33azyKHqdiUElOhT8EF5yMEeJukLOOIExUYXoTJSkfi8RdcWqgF+iY5BQVfSDQ+GUFTgaq21H+1CYT0bqzopd7Qn4s84UmGRfD08ITVxrCwmyM+qy/LA2vNkSMjNEmPnPLeL/EE/w/yLkBRxW2muGups8dfkGp0rmwRbye+iN0Pj/iSdjng1hQiRyHz1yP8OVHFhqazCRlmA==
mail-alias-created-date: 1752046281608
Received: from smtpclient.apple (unknown [17.156.200.36])
 by p00-icloudmta-asmtp-us-west-2a-20-percent-0 (Postfix) with ESMTPSA id
 D01771800126; Fri, 25 Dec 2026 11:04:40 +0000 (UTC)
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: Re: [PATCH] hw/display: advertise blob alignment to guest
From: Mohamed Mediouni <mohamed@unpredictable.fr>
In-Reply-To: <ZJ2ywxPE_FQURCLZL3PdY3CIh1a1AnH21KSE9-Gl7FkNQbg59BpKmw6JuS7bQLOMa-FvzdzRSP34z-sp2c2kMO7QrhMcjGM9deG7xaqcTlw=@proton.me>
Date: Fri, 25 Dec 2026 12:04:28 +0100
Cc: "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>,
 "qemu-trivial@nongnu.org" <qemu-trivial@nongnu.org>
Content-Transfer-Encoding: quoted-printable
Message-Id: <69C7CBDB-AC52-4CDC-AE08-DAA3FE52989B@unpredictable.fr>
References: <ZJ2ywxPE_FQURCLZL3PdY3CIh1a1AnH21KSE9-Gl7FkNQbg59BpKmw6JuS7bQLOMa-FvzdzRSP34z-sp2c2kMO7QrhMcjGM9deG7xaqcTlw=@proton.me>
To: chieokure <chieokure@proton.me>
X-Mailer: Apple Mail (2.3901.300.60.1.1)
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA0NCBTYWx0ZWRfX0t7XK+/JiXFT
 JLO41w0qnPhyPYtKKdf/p2+qQ2JfkpxRZQSePVB+ozUvRRw59BdgglemDp0sLnmY4ONdnZMSuSm
 pdfjwDJzong3sV+xhZasfPfO4sq/+YoKWFilutsBN55s1IcvtsccmZz5TIEzG41xoVvssu9kqtG
 RNPZkkoktv9e2J3wa7yGjdKlEMPyZYttpUMgeRKD2zSR1q3So9CZWEJhonEp0hEh1gcU+qjbeUM
 hmLyh6scRiv6bn8BODKIH00ErJbT1HguJRpp/aTaA+Njy+lqUkW/BZSpYIxf1TSJPy7whqzNbZz
 yEhAuboSaLbSZwj/hu16ZfaTrE4whX7G2cjHQA567V2Z+8ZlT8UBFOV9+JOw+4=
X-Authority-Info-Out: v=2.4 cv=FeWiV5+6 c=1 sm=1 tr=0 ts=6b2e4dcb
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=c8vfPlyRl1mTKFn8zNL0:22 a=fTT_BlTF5xfLCWSJyvcG:22
 a=KKAkSRfTAAAA:8 a=OAghS5XvmnYp626GWuEA:9 a=QEXdDO2ut3YA:10
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: I1ROZKNPdv4XEZrjPCs8yw38UOLis5nN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA0NCBTYWx0ZWRfXyyTp1cdaVmqf
 TEmsX6hPgCkDOxA5NCi/0TNMo7TiJqASY6zyK4JFP9DzlpxS9Q1aR8z03M9MimvPqmYqlhLxb+x
 qdQUXVdK4eADQ3+eejR7ZS4zqPmnIMM=
X-Proofpoint-ORIG-GUID: I1ROZKNPdv4XEZrjPCs8yw38UOLis5nN
X-JNJ: AAAAAAABHiEtxsK9pePHGqLNV/56n1B6vEFnQAeeeTzX5FSAliE2JQ7ObpzuPlMIQnsaGk
 SeMWlXb9M+LNvQ7IBVbZwaPU0Hp+7fpIi2g62mVb72F1+YucEaRGnm8t0wjLGhXbrRntu0
 4M8BE9E9jUJOs4F4Y5jS7Q+AV1VJWwT6NhuoX7Cam51wNltRkRok8WNMQGrJtxptq5sCZT
 29qHqW3KY96xqcfuuebotXN3oc7TAcqP6oZa+lTMmjkI0dBc5t4yiIEu7eO2zKP7JgaQel
 R0lE/MMYQudHT59Z5rhZFDhuwndzfPlObrqvZZiHJe0/mX45Qy/5sPFKheqaC8Lpbn0+Iw
 WxmxqvXrrDVE95vyCb6hmOajbe7zStuC3gfJXcIuiE5w22xB+phWjpSv69h1jnzaHntwx4
 Vk4b/xEexAtUaUnIY0RIjeDSU2WyqNUZxjCt11pdytHyAz/SzOTax7rWMQUf1OqHhPq2hU
 GzMQi4Be2X1NpcnX4QMJzOqjiFtEVYVnIPRS4DiI3yK8f9b3Y6rnTRRUWPihU2GefSFhDW
 Ikn79gx531xLTCvoP73eTOheyMke3VHzMqwNWMYmmJWTmv0YAOVq8PFAnES4sHZU+Hqi2d
 4FQX3wp4T4Sq9r7FGL7W861DxX+OLvN8DyiU3xp+/duvh6FETQuhTvoKxYuAUjbKyinWdQ
 Yfq9Dzb0X0awPr9hHaVjoGwknXCfsB8Xsao/xAfPZx1st7ASw6n3dlyIcfp/VRKVZrRSGE
 x3pvWLY92AfovGJZGE8y1hLjhN6uuH7QvI20+xFqlzHq8uSt1oPX5PJuXHyVHVplY9Uhph
 vO1dh0GRr0jKBuSY4fKoHfOfmlwZEttG81Eco6Gf6B3CIpLb6ASdEC5nIeKtoGnDKk3okr
 doKJjr8dhjytPEC/9+0c0ocdWQM8Jgu+Jw9Kh6L6uDkUNdXsKzpj41IedG0in8l74Bg23O
 WkTwYXGHNd27mlSD3+08RoCdvQD13hAbkhmFlrmLVm5ugFMqhT4ja4/Ky7SJKhv3i0WXl2
 TnzQGCkVpn7RMZ3c+R+I6OTc8ReUzMfrkvKfjO8ZLMyjCFEH1FvhoIp/aorOZKTj1a7OY4
 mvbyn6fWlY9FCM9u1YYeJhEODlUFBlWuQUg8z3PrYoUZbCKg6U/WWbU8XW5hx5uu65m5+f
 fARd0AfWjtWpw4eSxpT/PnlhZtUL6qGqsqjEEY0AQWhHmXnC8yvqnlMeatx/461hM44ZHg
 1xeqsRRG8wdO3Lj7aOrmB47/ahBhy1yn9Zz5ilP66JlmNjQv2cYj6SomwdgfuFB0PVUX+5
 KwlzMk5iUt8XlTFb2Ad4vOL4CXwiXBO+Ra7CVqQWRUXA+fe5yiRzfdnaKIcJgdJV+QIKzQ
 UTgR6zegQWMcZM1Rdi1mq8Q=
Received-SPF: pass client-ip=2a01:b747:3000:200::c;
 envelope-from=mohamed@unpredictable.fr; helo=outbound.mr.icloud.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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



> On 24. Dec 2026, at 21:02, chieokure <chieokure@proton.me> wrote:
>=20
> MAP_FIXED (used by venus) requires host-page-aligned addresses. Venus =
already respects this advertised value, so this patch fixes venus on >4k =
page size devices.

Hi,

You don=E2=80=99t have a signed-off-by

But trivial patch so:

Reviewed-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>

>=20
> diff --git a/hw/display/virtio-gpu-base.c =
b/hw/display/virtio-gpu-base.c
> index 270fbaa..abcac33 100644
> --- a/hw/display/virtio-gpu-base.c
> +++ b/hw/display/virtio-gpu-base.c
> @@ -269,6 +269,7 @@ virtio_gpu_base_get_features(VirtIODevice *vdev, =
uint64_t features,
>      }
>      if (virtio_gpu_blob_enabled(g->conf)) {
>          features |=3D (1 << VIRTIO_GPU_F_RESOURCE_BLOB);
> +        features |=3D (1 << VIRTIO_GPU_F_BLOB_ALIGNMENT);
>      }
>      if (virtio_gpu_context_init_enabled(g->conf)) {
>          features |=3D (1 << VIRTIO_GPU_F_CONTEXT_INIT);
> diff --git a/hw/display/virtio-gpu.c b/hw/display/virtio-gpu.c
> index d248e50..ce260e8 100644
> --- a/hw/display/virtio-gpu.c
> +++ b/hw/display/virtio-gpu.c
> @@ -1785,6 +1785,9 @@ void virtio_gpu_device_realize(DeviceState =
*qdev, Error **errp)
>  #endif
>      }
>  +    g->parent_obj.virtio_config.blob_alignment =3D
> +        cpu_to_le32(qemu_real_host_page_size());
> +
>      if (!virtio_gpu_base_device_realize(qdev,
>                                          virtio_gpu_handle_ctrl_cb,
>                                          virtio_gpu_handle_cursor_cb,

A different patch proposal would be=20


if (qemu_real_host_page_size() > 4096) {
    features |=3D (1 << VIRTIO_GPU_F_BLOB_ALIGNMENT);
}


if (qemu_real_host_page_size() > 4096) {
    g->parent_obj.virtio_config.blob_alignment =3D
        cpu_to_le32(qemu_real_host_page_size());
}

But this looks okay


