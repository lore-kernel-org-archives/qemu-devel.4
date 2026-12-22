Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5FF1606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 14:24:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unpredictable.fr header.i=@unpredictable.fr header.a=rsa-sha256 header.s=sig1 header.b=EUEOAMgv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg0mN-0002Ut-7L; Tue, 22 Dec 2026 09:23:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xg0mM-0002Uj-4X
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 09:23:50 -0500
Received: from ms-2003k-snip6-5.eps.apple.com ([2a01:b747:3002:201::60]
 helo=outbound.ms.icloud.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xg0mI-0004ac-Ur
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 09:23:49 -0500
Received: from outbound.ms.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-west-3a-10-percent-2 (Postfix) with ESMTPS id
 85C7A180011D; Tue, 22 Dec 2026 14:23:38 +0000 (UTC)
X-ICL-RepId: 01a29e22-eb61-7a6b-a9d3-15564fbc5b0d
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unpredictable.fr;
 s=sig1; t=1797949421; x=1829485421;
 bh=wDppW5dQwwseJ8MxfU59hkQqOOLYqXqydFDKyEV6KSc=;
 h=Content-Type:Mime-Version:Subject:From:Date:Message-Id:To:x-icloud-hme;
 b=EUEOAMgvM5y7N7VGrHxYls0hxZJd6KrJKfVk6VMDPhdlOqocT+a/6+6rW7jwhZFD36Vo2verlTYQHwnoeTTG3gXCUZuz+nhBpAnpTsDaBouN6MCiLmHfq3r7G5BkVkztzgFPw1qhs7gNiDPfTf68WYocbfZGd4UeXiz/hI/Ftvfev5EhdF1CKcD29f19xjJHgZChzt9LGF3bQ9b5A1Nrj+a7cZB0sjsq8s/X1OUab2QpTXcnTmwzBRh8qAudUgsvXksPhHoKL/umwzrfpYqb7flbkHuumprqCDaj79c+VVuZ13P9vF5qJxhDs7Zr3dbQk74SuyxNkcrl4KJiPdyKiA==
mail-alias-created-date: 1752046281608
Received: from smtpclient.apple (unknown [17.156.208.39])
 by p00-icloudmta-asmtp-us-west-3a-10-percent-2 (Postfix) with ESMTPSA id
 36ED61800174; Tue, 22 Dec 2026 14:23:35 +0000 (UTC)
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: Re: [RFC PATCH 0/4] GiantVM based on shared memory
From: Mohamed Mediouni <mohamed@unpredictable.fr>
In-Reply-To: <20261222084558.1329887-1-muliang.shou@sjtu.edu.cn>
Date: Tue, 22 Dec 2026 15:23:22 +0100
Cc: qemu-devel@nongnu.org, kvm@vger.kernel.org, pbonzini@redhat.com,
 mtosatti@redhat.com, richard.henderson@linaro.org, mst@redhat.com,
 david@kernel.org, imammedo@redhat.com, cohuck@redhat.com,
 philmd@oss.qualcomm.com, zhao1.liu@intel.com, marcandre.lureau@redhat.com,
 berrange@redhat.com, pierrick.bouvier@oss.qualcomm.com,
 alex.bennee@linaro.org, liulingling@sjtu.edu.cn
Content-Transfer-Encoding: quoted-printable
Message-Id: <BF2F6006-090A-43CE-A2D4-D9D9B84F8401@unpredictable.fr>
References: <20261222084558.1329887-1-muliang.shou@sjtu.edu.cn>
To: Muliang Shou <muliang.shou@sjtu.edu.cn>
X-Mailer: Apple Mail (2.3901.300.60.1.1)
X-Authority-Info-Out: v=2.4 cv=f5ndl+yM c=1 sm=1 tr=0 ts=6b2a87eb
 cx=c_apl:c_pps:t_out a=kRaGL2Q7qLiahLf3O6OaIA==:117
 a=kRaGL2Q7qLiahLf3O6OaIA==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=fajnDIswKVxD1YtQT70F:22 a=VVJ28YZw67JHBSQwrKnE:22
 a=VwQbUJbxAAAA:8 a=NEAV23lmAAAA:8 a=WjrnTsyAAAAA:8 a=kTakKMPAAAAA:8
 a=vnREMb7VAAAA:8 a=zd2uoN0lAAAA:8 a=pGLkceISAAAA:8 a=vmRs-G6OAAAA:8
 a=fOfBHmfzHGFslNl_C48A:9 a=qcg49hLlgF0N60+LroqrWnV/Vu4=:19 a=QEXdDO2ut3YA:10
 a=kGD1ucoiSuCpVeykgHJB:22 a=uLSFYZeSjgb_eomtY0KL:22 a=HKORz6sFe8tD_csCkdBY:22
X-Proofpoint-ORIG-GUID: wB7z52EW7yNXZqsuST21cI9LUcndz0Cy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0MSBTYWx0ZWRfX+T6AhH2xP3zx
 meulTN6YZH39NESW4SrXhny4ISAlsnv3Hs3L/PT2GJGiHUOPHmNxKFFkGjW9k/sdq6lNRMPNfYC
 WZX/3vyxq6BaaGz54VNuMWOFgxXOuFwNijTZENKDTQbp2BbFgdiGyBQxEHU0orStI7fkVAK3yA3
 XBb6EDjzYE9wX88KSpQcEQnvemfm6ij/Uyjpvw1Rl3PBgIEiz22vecQfOg0PbNdoWX8kvPAiffc
 Jn1BateXMqZqvO8avxiyUwVivPJxXWtkxdQsUvYL+zN8HGI8fQMWwUafmQIzlqZJXk3ymMXm0Wg
 x3xotVhErc26PaydfNL3sY7bGUen5aYOWT3+x4Zhc2hQV7OUxusgiPM7ycdUCU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0MSBTYWx0ZWRfX1fZ9sYls1HAp
 BOMcLxMjpP+sQH566T+3ZQSEfZ+h5GwP6SIZStZiYD/hQvZPQ0alFQgLgVo2Pc/rtyHu2wdL4mm
 BQXBDrly8e7mwt7HsKQGX7o5mzqyITA=
X-Proofpoint-GUID: wB7z52EW7yNXZqsuST21cI9LUcndz0Cy
X-JNJ: AAAAAAABjJkOimHqpiUk9lpKaQJh2OvLY9Zqd+31wFBNn6AxIeVEBjUAuv8c7y12FTvK2S
 OKKFMr7gFL03jcpqW6wuNI+0oXcLIgc/QDnGjPgB4xt9z7p+sjQ5NQOOjnlUKiLiOGrutl
 Kq0XMJXGo1Qzxe6t941gfDYVxX41dZzKCYFoS4mUZIcrnD+ectV5sC1CCv0MJG7Q9wP7h5
 B/6VMsOPH0TQlgY6kBhLXbSUl84MamNUZG6PtQdiQwtT517hOo1osCXavSeQ0iAvo4e+sU
 tKSCwg7p+OjwYpGVfr8X8mnsrCC1UNFZ4ayoy/G9rg/GQerMUVwBzvax+Lf4YZKrqSen4a
 x5by7Q5nUZ4DnZ+MlmSWEXamzs+wJTq5ys4n14Hut0TDJmivtUpLt4wDsUr6vhftv3HbyV
 y5+KPk/rCUp65izTPvd6L3snMQmlVNK9HKseaHA4QNyzF4cL2LcKGMmYgQanX4eZGZgDDi
 IS8Nic50TEj5h1pxDwmd2iPKOqaD12esmLmuAqnqfbraqrVSw8RJ9PG9vTS+VX/lMmqF2e
 gZJnMihAOUqDmqAy/Wa/xquegkntBuwwab+ofgwVSkm02ZWZFmD9ichpGwA6sGE0m5EX2t
 RubiEIOJs96ZNOaXrEtyQawTiQwFWw7tRfJZ4nD2X89x2A+miHbmQQ38+1yKj2X/swVN3K
 s1GxVJJ8IbHod1iaC1cCF/0nmr5DaOB4iAhGZWZisYDuPRB1+SgbV+UUcl4WaEoCeZeWhH
 gJAfvoDmwiW7SznaPf7c8JziH2F9sjwZdeZj/JlV+4Pgf8BkyXzbfudPjZwmFjfLVTcQtR
 pR7QlLLBJBwBiAFHjukWN1rF6x52VunTEmKIMgy4HFNy1xP1vd2lEOi9qrqOA0SMtyO6kE
 F7rocXW0SSg/IYL7DuFWC1BXL3GJZOkSvfwCc9nl+YsxUrWwCxYl3tyX0c+ErPdJ1pzkzu
 gZ/S6m9KYgFg52f8vWEUZaanP0pAL7sDRDlELPn7ETwE58gfB1ddGXVG1kbinI4yFyR1xB
 RaEGXpJxUKItixFezDjzgTEGU6aB5hCwzATZzfWD52Dl1IlC7pR24ahUMcjKgNzG/5pzIH
 tHLLI3glanLf9Kf/GKwtWJbqZD0jEg0MehPEHo2R+H616UUJDaPf0QYPperqkxdAwTVOGu
 HTv9LaUjW59oMNJzj1RPx2tSfDUHuN25VjFJmlF/qAsDogyX58+wOmyybR3GfW32Rbogcd
 F38FzGOeUGnbd3QNfpmiKQVmVLbMZcbg2vK+c8scRP1ZMWjzpl/+nRvhkTVOvtCTNCF9NB
 3T0H+55cuJf0TtT9nFw7WCOzjDQ6eTeeurPEfecIyVBysC+HcIAxUuKS39eD7/Jz2NkndB
 Yut4abyggyEx9DESbIMecq6970M9VGLVo36Z3g83wdEo4Gwz8PLAKGptf7IJrLF3W8Tpb1
 BSExXvVbbWRmGre5kZ9xrjlk+W2rzySW8Gzyg8crD+wuOKm2v7HfWXUq9MMbwSpUVWGQ+L
 bPNXrwgCVyqktil2oJQKNXJbLTKtEW/UqZCWsl/L5UwSQmQ7LaKwID9aNZBfw7iy9x/Tsx
 2xf6UxC7iSLirdwg==
Received-SPF: pass client-ip=2a01:b747:3002:201::60;
 envelope-from=mohamed@unpredictable.fr; helo=outbound.ms.icloud.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On 22. Dec 2026, at 09:45, Muliang Shou <muliang.shou@sjtu.edu.cn> =
wrote:
>=20
> From: "muliang.shou" <muliang.shou@sjtu.edu.cn>
>=20
> GiantVM is a many-to-one virtualization framework built atop QEMU/KVM.

Hello :)

Have been following this for a while, congrats

>=20
> Many-to-one virtualization aims to aggregate commodity servers into =
one
> logical machine while preserving the standard VM abstraction based on
> Distributed Shared Memory (DSM) as pioneered by Prof. Kai Li back in =
1986.
>=20
> As modern AI, big-data, and scientific workloads crave VMs whose CPU =
and
> memory demands exceed the capacity of a single physical server, the =
old
> dilemma strikes back. Scaling-up is increasingly costly due to =
diminishing
> returns, especially the memory wall, while scale-out clusters often =
require
> application refactoring and introduce message-passing overhead.
>=20
> GiantVM is our attempt to answer the following question: if a leopard =
can't
> change its spot, can we strike a balance between scaling-out and =
scaling-up
> to draw on the best of both worlds?

vSMP as precedent for this too=E2=80=A6 although that didn=E2=80=99t =
perform that well at the time.

>=20
> We feel confident to propose our solution that aggregates multiple
> physical hosts into a single virtual machine while keeping the guest =
OS
> and applications unmodified.
>=20
> 1. Key benefits
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>=20
> The architecture provides several key benefits for memory-intensive
> services and HPC applications:
> -- Simplified programming model. GiantVM provides a shared-memory
> abstraction, so
> developers can access shared data almost like local memory.
> -- Higher resource utilization and scalable memory capacity.
> -- Transparent data sharing and migration.
> -- Integration with RDMA, CXL, UnifiedBus, and other modern high-speed
> interconnects for more performance optimization (Under active =
development;
> see Roadmap section).
>=20
> 2. Architecture
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> =
+---------------------------------------------------------------------+
> |                       Guest OS (four-vCPU example)                  =
|
> =
+--------------+---------------------------------------+--------------+
>               |                                       |
> +--------------+--------------+         =
+--------------+--------------+
> |          QEMU (BSP)         |         |          QEMU (AP)          =
|
> | +-------------------------+ |         | +-------------------------+ =
|
> | |    Local vCPUs: 0-1     | |         | |    Placeholders: 0-1    | =
|
> | |    Placeholders: 2-3    | |         | |    Local vCPUs: 2-3     | =
|
> | +-------------------------+ |         | +-------------------------+ =
|
> | |       GVM router        | |         | |       GVM router        | =
|
> | +-------------------------+ |         | +-------------------------+ =
|
> +--------------+--------------+         =
+--------------+--------------+
>               |                                       |
> +--------------+--------------+         =
+--------------+--------------+
> |           Host OS           |         |           Host OS           =
|
> +-----------------------------+         =
+-----------------------------+
> |           hardware          |         |           hardware          =
|
> +-----------------------------+         =
+-----------------------------+
>=20
> This series provides the foundational support for the coordination =
across
> QEMU instances needed for the GiantVM shared-memory setup.
>=20
> It divides the guest's vCPUs between the instances while retaining the
> complete CPU topology in each. Both instances map the same guest RAM,
> enabling the vCPUs to access the shared memory.
>=20
> The series also introduces a router to forward I/O requests and =
interrupts
> between the two instances, which allows existing QEMU device models =
serve=20
> vCPUs on either side.
>=20
> 3. Implementation
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> This series makes the following changes:
>=20
>  - Adds -local-cpu to select the vCPUs to run locally and retains
>    placeholders for remote vCPUs in the guest CPU topology.
>  - Adds -shm-path to specify a shared backing file for guest RAM.

hmm=E2=80=A6 would guestmemfd integration for this design be worthwhile?

>  - Introduces the GVM router to forward I/O requests and interrupts =
across
>    nodes.
>=20
> Forwarding interprocessor interrupts (IPIs) requires cooperation from =
KVM.

As a note: we need the KVM side to be merged upstream before this is =
merged.

> With kernel-irqchip=3Dsplit, the I/O APIC is emulated by QEMU while =
the local
> APIC (LAPIC) is left for KVM. A companion KVM extension reports =
selected
> LAPIC writes to QEMU so the router can forward IPIs without moving =
LAPIC
> emulation into userspace. This avoids reintroducing a mode removed in=20=

> QEMU 8.0 for x86 KVM as well as the potential overhead.

Yeah, user-mode LAPIC is a no. kernel-irqchip=3Dsplit is encouraged and =
is
here to stay.

>=20
> 4. Patch Layout
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>  01: Build option, shared guest RAM, and vCPU partition configuration
>  02: Local vCPU execution and synchronization of remote vCPU =
placeholders
>  03: KVM interrupt forwarding ABI definitions in linux-headers
>  04: GVM router for device I/O and interrupt forwarding with
>      kernel-irqchip=3Dsplit
>=20
> GiantVM support is disabled by default. To build QEMU with GiantVM =
support,
> pass --enable-gvm to configure.
>=20
> 5. Performance Data
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> CoreMark was run on VMs configured with different vCPU counts to =
compare
> the GiantVM shared-memory setup with a regular VM baseline.  Each VM =
was
> configured with 64 GiB of memory, and the tested vCPU counts were 4, =
8,
> 16, 32, 64, 72, and 128.  The reported values are CoreMark scores, =
where
> higher is better.
>=20
>  Cores  GVM score  GVM speedup  VM score  VM speedup  GVM/VM
>  4      98783      1.00x        101032    1.00x       97.77%
>  8      205642     2.08x        210817    2.09x       97.55%
>  16     390974     3.96x        400500    3.96x       97.62%
>  32     744099     7.53x        800328    7.92x       92.97%
>  64     1477804    14.96x       1629535   16.13x      90.69%
>  72     1511546    15.30x       1810068   17.92x      83.51%
>  128    2531447    25.63x       2556548   25.30x      99.02%
>=20
> Across these CoreMark runs, the GiantVM shared-memory configuration
> achieved 83.51% to 99.02% of the regular VM score. Relative to its
> 4-core result, GiantVM scaled to 25.63x at 128 cores, while the =
regular
> VM scaled to 25.30x.
>=20
> 6. Scope
> =3D=3D=3D=3D=3D=3D=3D=3D
> Thanks for your interest in our humble project!
>=20
> We wish to publish a functional core architecture and gather initial
> feedback on the high-level design and overall approach in this Request
> for Comments(RFC) submission. Specific implementation and optimization
> details are curated in our GitHub repo on a rolling basis.
>=20
> The patch represents a foundational framework for GiantVM support. It
> provides a basic infrastructure and rudimentary resource sharing
> mechanisms. We welcome the community to leverage this initial =
groundwork
> and build solutions on their own. Advanced features such as DSM memory
> management and software coherence framework is planned for future =
work.

Am curious on if you=E2=80=99re planning to have that mostly on the =
user-mode side
or if the cross-node comm side will be in-kernel.

Because if you do the latter might as well have interrupt routing be in =
the
kernel as well down the road.

>=20
> Community testing and feedback on various hardware setup,
> configurations, and workloads would be greatly appreciated!

To confirm, IOMMU support is not planned for such a virtual machine?
>=20
> Our RFC on the kernel email list can be found here (w/ KVM =
modifications):
> =
https://lore.kernel.org/all/20260605100031.834938-1-muliang.shou@sjtu.edu.=
cn/T/>
>=20
> We also curate a try-out patch with ready-made images. See README at:
> https://github.com/GiantVM/GVM-kernel
>=20
> 7. Roadmap
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> Future GiantVM work includes the following items:
>=20
>  - GiantVM over TCP.  This implementation is not
>    included in this submission, but is available in the GiantVM QEMU =
and
>    kernel repositories.
>=20
> Link: https://github.com/GiantVM/GVM-qemu
> Link: https://github.com/GiantVM/GVM-kernel
>=20
>  - RDMA support, completed and coming soon.
>  - CXL support, completed and coming soon.
>  - Huawei UnifiedBus support, completed and under testing.
>  - ARM architecture support, completed and coming soon.
>  - RISC-V support, completed and submitted a PR to RVCK recently.
>=20
> Link: https://github.com/RVCK-Project/rvck/pull/571
>=20
> 8. Project References
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> [General Info]
>  Organization: Trusted Cloud Group, Institute of Scalable Computing,
>                Shanghai Jiao Tong University
>  Website:
> Link: https://giantvm.github.io/
>  Repository:
> Link: https://github.com/GiantVM
>=20
> [Publications]
>  - Xingguo Jia, Jin Zhang, Boshi Yu, Xingyue Qian, Zhengwei Qi,
>    Haibing Guan:
>    "GiantVM: A Novel Distributed Hypervisor for Resource Aggregation =
with
>    DSM-aware Optimizations." ACM Trans. Archit. Code Optim. 19(2):
>    20:1-20:27 (2022).
>  - Jin Zhang, Zhuocheng Ding, Yubin Chen, Xingguo Jia, Boshi Yu,
>    Zhengwei Qi, Haibing Guan: "GiantVM: a type-II hypervisor =
implementing
>    many-to-one virtualization." VEE 2020: 30-44.
>=20
> [KVM Forum Presentations]
>  - KVM Forum 2025: "GiantVM: A Many-to-one Virtualization System Built
>    Atop the QEMU/KVM Hypervisor"
> Link: https://pretalx.com/kvm-forum-2025/talk/MDGYZG/
>  - KVM Forum 2018: "Distributed QEMU" by Yubin Chen & Zhuocheng Ding
>    (Video)
> Link: https://www.youtube.com/watch?v=3DGprmhYU1M8Q
>=20
> [Citations]
>  - Kai Li: "Shared virtual memory on loosely coupled multiprocessors."
>  PhD Dissertation, Yale University, 1986.
>=20
> 9. Acknowledgments
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> This work builds on a multi-year research and engineering effort.  We =
thank
> the following contributors for their work across different phases of =
the
> project:
>=20
> [Initial Project Development - Linux 4.19 era]
>  Ding Zhuocheng <tcbbd@sjtu.edu.cn>
>  Chen Yubin <binsschen@sjtu.edu.cn>
>  Zhang Jin <jzhang3002@sjtu.edu.cn>
>  Wang Yun <yunwang94@sjtu.edu.cn>
>  Ma Jiacheng <jiacheng.ma@amd.com>
>  Yu Boshi <201608ybs@sjtu.edu.cn>
>  Jia Xingguo <jiaxg1998@sjtu.edu.cn>
>  Chen Weiye <vorringer@sjtu.edu.cn>
>  Wu Chenggang <wuchenggang@sjtu.edu.cn>
>  Xiang Yuxin <xiangyuxin@sjtu.edu.cn>
>=20
> [Modernization, Upstream Development, and Active Maintenance]
>  Xiong Tianlei <qmyyxtl@sjtu.edu.cn>
>  Xu Kailiang <xukl2019@sjtu.edu.cn>
>  Xue Songtao <xxxlhhxz@sjtu.edu.cn>
>  Shou Muliang <muliang.shou@sjtu.edu.cn>
>  Han Fengze <adoniswhite926@gmail.com>
>  Ren Luobin <renluobin0257@gmail.com>
>  Liu Lingling <liulingling@sjtu.edu.com>
>=20
> Muliang Shou (4):
>  gvm: add shared memory and vCPU partitioning support
>  kvm: support partitioned vCPU execution for GVM
>  linux-headers: add GVM interrupt forwarding ABI
>  gvm: add cross-node I/O and interrupt forwarding
>=20
> MAINTAINERS                   |   9 +
> accel/kvm/kvm-accel-ops.c     |  11 +
> accel/kvm/kvm-all.c           |  61 +++
> backends/hostmem-ram.c        |  19 +
> gvm-router.c                  | 993 ++++++++++++++++++++++++++++++++++
> gvm-router.h                  |  38 ++
> hw/i386/kvm/clock.c           |  26 +
> hw/i386/vapic.c               |  17 +
> hw/intc/ioapic.c              |  12 +
> include/hw/core/boards.h      |  11 +
> include/system/gvm.h          |  43 ++
> linux-headers/linux/kvm.h     |  48 ++
> meson.build                   |  17 +
> meson_options.txt             |   3 +
> qemu-options.hx               |  23 +
> scripts/meson-buildoptions.sh |   3 +
> system/cpus.c                 |  30 +
> system/gvm.c                  | 194 +++++++
> system/runstate.c             |  38 ++
> system/vl.c                   |  32 ++
> target/i386/kvm/kvm.c         |  26 +
> 21 files changed, 1654 insertions(+)
> create mode 100644 gvm-router.c
> create mode 100644 gvm-router.h
> create mode 100644 include/system/gvm.h
> create mode 100644 system/gvm.c
>=20
> --=20
> 2.43.0
>=20
>=20


