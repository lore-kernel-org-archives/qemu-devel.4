Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89229606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 25 Dec 2026 21:58:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Q65WgHfT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhDIE-0002CA-NL; Fri, 25 Dec 2026 16:57:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xhDID-0002Bl-Ev
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 16:57:41 -0500
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xhDIB-0001cs-Nx
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 16:57:41 -0500
Received: by mail-pj1-x102c.google.com with SMTP id
 98e67ed59e1d1-3bbb040e424so1811374a91.0
 for <qemu-devel@nongnu.org>; Fri, 25 Dec 2026 13:57:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798235858; x=1798840658; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=mrqJ1690eJVZhd3fam/zCIheXVYhJOq3/ABnJWMvSqc=;
 b=Q65WgHfTaPSZ4sJD2+G2P12Hv1DEKL87Mbpb6lMaC6sVXBlRheRpfCjCoTpMfrCEUB
 HdJ8WqodlGLsXrHzbPcUqGU5bnqGWfJMXd3YTmSXe2HCwM2pgsJo5rlnIUCiAcwFJ6Tt
 BG0fsDZ9gIb3FiTvLzcioR9xCoMZdPpRMiJoQnpfEM5znSHt2ZNa7ueZcDgpK01FsJB6
 +i3KNwwPVwtnYf0ril1mkk1F1O5OD3q3SkniTktXnNayMVdvcp/aYmtka1gGpSYjR9M9
 i7hMeCETk6jKteapdRh34oZVd1wwBX8Un/fNyaMLRS68aPJSHixeGIxMLuyn0vDleKnH
 3z4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798235858; x=1798840658;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mrqJ1690eJVZhd3fam/zCIheXVYhJOq3/ABnJWMvSqc=;
 b=GxHMtomWRu9hMNvKSb9txsMsai+Ju23sVOZ79SJBDha5BTULwXczyBw78QvQBD5lpT
 yACsAy20iVTh0bRM8iBm0P3VhKvYD6CAKpcYQkloioZ6RMVQNw7U2VjfAJI6lrNoPEIs
 fjDYrYluzETN5xFTdvQd1hSZi/GSaTJ/pd6Xj3jI76Hick8xwxiuV8b3C50nzkISytM8
 pf+6CenCniBsrDa3oGuRdk17V0Fo2/RhrvjODwdnfro3UqoAM2lTAI94X/nIOM8syejm
 UoOjXGyVAkO3fJ0hq+Z+bvtPV2bBohhoFeyWmnO6a3YAR4Zo52Va5gD/DKWbcXgKfElT
 iARQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFf5ZnbV0FQqxsJ3ZxuASRasH7ACGT8YfDbd+EXyQZH+8pFEZj7jTo1E7DacdNCNVt3OE3ULkdGONmZ@nongnu.org
X-Gm-Message-State: AB4q+uE5EsB+dlHrrdT0qZwfPLWnRaQBUElpC7N+YGEYiyCsFz2uQW2M
 Zmk93e+DER6BYtGsdmiXtViJD23hJBhzPIjCgksuzxfaplscfLBeZQUfVz7FdblWlN4=
X-Gm-Gg: AZFdTZeSs/qpzo4a2lYdY6I0jwJHBN2Xh0AxBU//x4rDGqaxtoz4VXHmtuFZOSjjTOg
 kNesSTUIr1///nZxkbwkJKsLxuI+z5KdwmDW1Kr0iled55wxoIf5CGxZukYQe+RpLhLl/gY6fo6
 LAZWd46uvqkb6sNzLjRIvWtqRv5Ieq42UctkmtSUlOEX6vJc8b6JyHIwPIw3CgCge3z6Qa69Tnq
 x2tNUNJDYnJ703LoaMxat628B9R6WNuY5HewhHycP2o2cIfMoFVhdbP3dNVWm81rHuai8Y29LCA
 tvBNAt/Y+fRpvmjhrgAed8OmJODtl5vjOVKlb8hZFHcPH381cXxn96jG6VuuOr4o9bPGIw+tDmO
 FBubvkl33yevAAiz7P+RCz3SYMQ6cUW7w+q6gvsjUxXi9QC44EEMJS7CG6oXaUMxjlJjWVrRPl8
 qKjaNaRouwpersQPES0qQsMlNH3BsyCFylYPav73PxCNpH5pvOhneL2Misu+MRpkbmNN1crY6yH
 ytq548MG/SM3Rs2qscpJTRqe/E+TD9XubV6zBjxB2Z+LS5wWU4su4Bah02ce3uMAHOrZulkj+jA
 YG6eFbGP88YrZ91R8GzsNmL1tUmXWH+poeEBKLULX/1Ur78iDTjyd2k/M4ZYL4Nsxq0Pi9PxTgu
 Ba6/EuxtIJhRlM5qwn4wOxXDhJaLHNp0bAEE=
X-Received: by 2002:a17:90b:1a8e:b0:3bb:96e5:4cc4 with SMTP id
 98e67ed59e1d1-3bbbb4a0461mr11152196a91.22.1798235857692; 
 Fri, 25 Dec 2026 13:57:37 -0800 (PST)
Received: from [10.192.128.227] (27-32-214-46.tpgi.com.au. [27.32.214.46])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98939a3casm18780748a91.0.2026.12.25.13.57.34
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 25 Dec 2026 13:57:37 -0800 (PST)
Message-ID: <14f8c226-557f-4999-bf10-647724d6f2bf@linaro.org>
Date: Sat, 26 Dec 2026 08:57:31 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 0/8] 9p queue 2026-12-23
To: Christian Schoenebeck <qemu_oss@crudebyte.com>, qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Greg Kurz <groug@kaod.org>,
 Fabiano Rosas <farosas@suse.de>
References: <cover.1798020584.git.qemu_oss@crudebyte.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <cover.1798020584.git.qemu_oss@crudebyte.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102c;
 envelope-from=richard.henderson@linaro.org; helo=mail-pj1-x102c.google.com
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/23/26 21:09, Christian Schoenebeck wrote:
> The following changes since commit 096b0687e608d8b29fb16768af27c46bb4a44da1:
> 
>    Merge tag 'pull-riscv-to-apply-20261222' ofhttps://github.com/alistair23/qemu into staging (2026-12-22 18:48:38 +1100)
> 
> are available in the Git repository at:
> 
>    https://github.com/cschoenebeck/qemu.git tags/pull-9p-20261223
> 
> for you to fetch changes up to 3056b2f6089e97f799fe28fa34129b4b38eb50b7:
> 
>    tests/9p: add FID type atomicity test cases (2026-12-22 20:48:54 +0100)
> 
> ----------------------------------------------------------------
> 9pfs changes:
> 
> - Fix TOCTUA on concurrent FID-type assignments (Gitlab issue #4664).
> 
> - Tests: suppress core dumps for tests expected to abort().

Test failure:

https://gitlab.com/qemu-project/qemu/-/jobs/19315115587#L730

41/568 qtest+qtest-ppc64+slow - qemu:qtest-ppc64/qos-test 
           ERROR           42.41s   killed by signal 6 SIGABRT

Also fails on a local build, so it should be easy to reproduce.


r~

