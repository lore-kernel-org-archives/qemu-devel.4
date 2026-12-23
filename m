Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EC3B606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:49:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SreeYlhk;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=OYmGX5Z7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgLm8-000663-QZ; Wed, 23 Dec 2026 07:49:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisinha@redhat.com>)
 id 1xgLkx-0005w7-8S
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 07:47:55 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisinha@redhat.com>)
 id 1xgLkq-00023a-M3
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 07:47:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798030055;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=mMAdpJzWA2qst8MEieKBTN7LC/e0t2onTMZhBZbSFvo=;
 b=SreeYlhkDQo/YRlFYp8JQaNRvUqSNKYWls9cEIxPHUsxnz83s6vRnB7IFqUEqQlDByNuAb
 0aw7EOVqDxjGgRBbfpi1N3u8QS0I09GCSYKMkwNWd/2I1eeDg0oBDWY43kAFm94ft8+D6H
 Rmm/dW2pcsBLeyq0NVypdA0EDsZab3Q=
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com
 [74.125.82.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-421-2qOyOiypNNyrZKsNF-7QZQ-1; Wed, 23 Dec 2026 12:47:33 +0000
X-MC-Unique: 2qOyOiypNNyrZKsNF-7QZQ-1
X-Mimecast-MFC-AGG-ID: 2qOyOiypNNyrZKsNF-7QZQ_1798030053
Received: by mail-dl1-f69.google.com with SMTP id
 a92af1059eb24-1c68ac7feddso2872278c88.0
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 04:47:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798030052; x=1798634852; darn=nongnu.org;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:content-type:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=mMAdpJzWA2qst8MEieKBTN7LC/e0t2onTMZhBZbSFvo=;
 b=OYmGX5Z7xROERj9btT5BX4N3PahLfIsZ9cpLX2UvUqlZQRnjEnZUp0cjjhMjFrkTTK
 AppkaKVU0LapU0cerh5YpBaR6dN+ikqXrpwptzOlbl5BqMZbthxI54QmHLle0G9iv0lQ
 IPGcXwy0aF3K7EJ3a+G18VWa29pcPlcWONGhD32XAf3EToV2+a/iIjpUBEGMEiBW60M6
 msoRyRF2psE5gmWEAtbV3HSWX1rcC/6ZuaznqjCWW2g3KSb00cGEoy8cNTxawouZysLI
 yCxsnV8biC88WwY8OQzGAWkbwbBCTcIXr1/bBKBEStlJ/V464nhawM3FZLjb/qYZM90d
 cCTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798030052; x=1798634852;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=mMAdpJzWA2qst8MEieKBTN7LC/e0t2onTMZhBZbSFvo=;
 b=sK1f5Qbhyilcg3dfnpICEZvbuNMXCYYeYNLYjOLeHh5Oa/V/S4hLDEmceZ82Tly+Qw
 0vSJMosZXfqAimi7tcc2wpja2obyLYfXmXvYtCHoSj355pSz21WtLZq35fGeoAPlzhzu
 B4zRmMTfTxnaPJZID85CN5YbcWVTlf7kN3D3P+YW/9aNTh+vjAY4mdV2vdJxnVCfnSvS
 W9MWIrQWk34cGmO2uwmWUQVPK6gWelvqUO9QYJ3ciG1WGeeFsNNJktsx4gtShlWjJbhd
 MB0P45lSO3oGb1+r6wLc7wovQ5Nn3+zHRs/Mnpq/phxw4byJZriOfrO8fUijXT4/8TNS
 VfiQ==
X-Gm-Message-State: AB4q+uF4I+6JopvX4ZoeywNy1A5+ASYQTYni0Sk2XCu6zMKLa9LReIPJ
 To4JPuPz3l3c8f3OVxcstTzcqJDAB1lnPMm+HCEoDvI4m1WzOUhoAW451QctE319V58A7gALMKp
 CHczN50lwsopLBIni8dlTnmm/WplfQdirUXo+RYIlXFLy39p3FdWzJwxJ
X-Gm-Gg: AZFdTZepRUkSKfYtVrt/nG6/LuKrWCmqnf7/WC4rR719HyPXfniO1bBcokU4W9+fepK
 FQjlWrNI/7u9T0dSJ3zKtEtW+xqV3AL8Z/H5JYCFTH1YVWjwXZ9oTM4y2IfJbwQUvBcedSj77tl
 8yHmtOLXYOp8rLXVuQjMgTPFfQTiM1XkWSJ3YuCsnl1uQcOwZHy/eAU9jlQHfeUhGFTtmxzmzI7
 b1AysY3VvZc1XVjKet0JlHHQXjhlGgAJnI4t0nlxFTYix+p+dtsHoWKmb1d3GU1VNyw551Fycb1
 n/UPGa9w03t8XdQ9ZeTL6J0cxVA8RccDsN7/KcbsdNze7yBvl4ODgkYCnh6GJaKepcXSQHI3cvw
 A2fVwLQxlPqvU0XwwnUi0NtSL/E5eNwfAKgNJL4IsXi2VgX49CYYoHoQpmRl2j8IQLevMfT8SpH
 R/1Qr1cId1ueYm2TzVe/elnp3Azp/HPJwdQ1D74w==
X-Received: by 2002:a05:7301:9f04:b0:386:9f4c:e07f with SMTP id
 5a478bee46e88-38b1829e054mr7395960eec.14.1798030052397; 
 Wed, 23 Dec 2026 04:47:32 -0800 (PST)
X-Received: by 2002:a05:7301:9f04:b0:386:9f4c:e07f with SMTP id
 5a478bee46e88-38b1829e054mr7395917eec.14.1798030051829; 
 Wed, 23 Dec 2026 04:47:31 -0800 (PST)
Received: from smtpclient.apple ([106.219.133.207])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a366873sm42548977eec.18.2026.12.23.04.47.28
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Wed, 23 Dec 2026 04:47:31 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.5\))
Subject: Re: [PATCH v2] i386/sev: Fix AP launch measurement across
 confidential reset
From: Ani Sinha <anisinha@redhat.com>
In-Reply-To: <ynorrog5kzkphc55grml6rvvkt2icphhlgdsvl4rzhclrgtw4l@pms6hohhmind>
Date: Wed, 23 Dec 2026 18:17:16 +0530
Cc: qemu-devel <qemu-devel@nongnu.org>, qemu-stable@nongnu.org,
 Paolo Bonzini <pbonzini@redhat.com>, Marcelo Tosatti <mtosatti@redhat.com>,
 Zhao Liu <zhao1.liu@intel.com>, kvm@vger.kernel.org,
 Gerd Hoffmann <kraxel@redhat.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <951C0C19-E6AC-40CF-BC8B-09ECAAB62312@redhat.com>
References: <20261208184129.24960-2-michael.roth@amd.com>
 <18FD7FAC-AC26-4118-AA2E-AE32B7DA96CA@redhat.com>
 <3s5i27z5pr2loimoesm4lsujb3wpcezl263gb64lcilg7zey4q@4vlaze3qrqqf>
 <73E70792-63F3-494D-A41C-F7F453DB92D6@redhat.com>
 <a374aurlqqfuek575f2xdymkqlokdknazef3inl4gdo5qb4w3z@vkhnqaw2biyq>
 <E660E9A5-3B09-4D3F-A62D-29B620287B74@redhat.com>
 <ynorrog5kzkphc55grml6rvvkt2icphhlgdsvl4rzhclrgtw4l@pms6hohhmind>
To: Michael Roth <michael.roth@amd.com>
X-Mailer: Apple Mail (2.3864.700.51.1.5)
Received-SPF: pass client-ip=170.10.129.124; envelope-from=anisinha@redhat.com;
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On 21 Dec 2026, at 9:04=E2=80=AFAM, Michael Roth =
<michael.roth@amd.com> wrote:
>=20
> On Thu, Dec 17, 2026 at 12:40:33PM +0530, Ani Sinha wrote:
>>=20
>>=20
>>> On 12 Dec 2026, at 4:19=E2=80=AFAM, Michael Roth =
<michael.roth@amd.com> wrote:
>>>=20
>>> ATM I'm leaning towards just doing this for v3 as a minimal fix for =
now:
>>>=20
>>> diff --git a/target/i386/sev.c b/target/i386/sev.c
>>> index 80c4263cff..738e7607b5 100644
>>> --- a/target/i386/sev.c
>>> +++ b/target/i386/sev.c
>>> @@ -2137,6 +2137,7 @@ static void sev_handle_reset(Object *obj, =
ResetType type)
>>>          return;
>>>      }
>>>=20
>>> +    cpu_synchronize_all_post_init();
>>>      sev_add_kernel_loader_hashes(&sev_load_ctx, &error_fatal);
>>>=20
>>> though it's a bit ugly that the kvm_reset_vmfd() sync and the one =
you're
>>> adding in igvm_reset_hold() become redundant, so let me know if you
>>> think we should do something a bit cleaner.
>>=20
>> Michael, do you want me to send a patch based on the discussion or =
are you going to?
>=20
> Some elements of my original patch are still needed for the non-IGVM =
SEV
> reset case, so I'll send a small v3 of this series that handles the =
IGVM
> reset as discussed, with an additional patch for the non-IGVM case.
>=20
> I've taken the liberty of adding your SoB as it's the patch you and =
Gerd
> tested but let me know if there's any objection.

Also this patch is 11.2 stable material as well. Fixes a critical issue.
I look forward to your patch.


>=20
> Thanks for the testing/recommendations!
>=20
> -Mike
>=20


