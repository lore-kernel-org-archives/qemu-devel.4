Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02183606A683
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 00:05:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Z/OBDwjT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjmbi-00062K-Ol; Fri, 01 Jan 2027 19:04:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjmba-00061y-U7
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 19:04:21 -0500
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjmbX-0003ra-K9
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 19:04:17 -0500
Received: by mail-dy1-x132a.google.com with SMTP id
 5a478bee46e88-38ab58f2d41so21211457eec.0
 for <qemu-devel@nongnu.org>; Fri, 01 Jan 2027 16:04:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798848254; x=1799453054;
 darn=nongnu.org; 
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:to:subject:user-agent:mime-version:date:message-id:from
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=+g7CJfGQC86wjACRaDiS51tw2nfZQyJYO0RAvt5jO/c=;
 b=Z/OBDwjTW4nrXzeI3oHm055yThzPVmiY0QAS+uKDiUFXNp/hGVThQIz0vAzVygm1UI
 WJUh1o+NW2w+2cQB3SOkx+L8E8drcKduD5KUrkaNGeGu6OAFcYyDbtu1c6e79Z3C7pTB
 wxChOR9USwBYYvoh3P+kkbuMou1ZHj9L1uzLpm+5oEwnyIVdEFzn7hA31giNN8gOUm0O
 SrysW6QeGzkG1GR1YuoDe65pJRs0s7K+V7K4JPLd0zeja/GdH1MH/jqKDGVqBu1D5Goi
 IiRVWtsB6WStHxFOoZaNNDzZE0CuCkjasFyiE33ce4iG6eUHvXbcQqLSC7juvb4iAukS
 QO8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798848254; x=1799453054;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:to:subject:user-agent:mime-version:date:message-id:from
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=+g7CJfGQC86wjACRaDiS51tw2nfZQyJYO0RAvt5jO/c=;
 b=EusI+m6Mrv/yd90Ah1orv65aSEKe00vCN+gRhUW3edg/ENDzdZdtKPQJYxulccHvj6
 MtUxMTC4zhhTzeFgNT4mCM9NeishNyDGvCOpqHlmqMt2VzYxE9HaEGUGXN5wS8D1gHRn
 rU4MRJ58A+OHWo0yZGw4tEJr2j2BqnGRq0bCuKO9/Ok0WHX5t9XqdOzFwOAtcS+/dqtT
 HnT568oxP2KgUCJYZQo0AolMp/TY/T9FnCLDcGddSuM7eYbY1Fob1bT8KPy3/kL0hIyj
 BggAOgiLOTCYlbYZPV0ONigRPtjy8Ffg4m7O+PHZqQHe+UPvWwO9889eNsZCCM/WPoL8
 PMjQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF7+2jtuEmBBulBHfadP4Yk7qg9JVtJk1pFKFaDMGeksRolGCw26LWIb5T0qaesknvhyuXxiskFngtE@nongnu.org
X-Gm-Message-State: AB4q+uHVgXmdMShZFsZCCHdcDU69Os46xJAObQgFXfRkCmOiE75QQNFI
 ydODzZT5YAexRGto5HlRChlh9UoR8XgfVcpphXqXMehqTUjqysyrjoC3cEnjDNT2XR4=
X-Gm-Gg: AZFdTZf3PfEEZBEbxU47KYuScWYtriCn9xFhzmZcMuJ0t3/wzqF64iwx/5t6Mu3tfwu
 QvNbMFUXJ0QGuwKz0VD875VU7+oSAWZrqwnvVbQcovNk1PZ+eacJ8yHs5rtZLfwEw7kVZfPVApr
 cyf8HKcBF2f7Bef980j/wyBt3EaYWIk94inUObC3mUyEHPXfec2d/PRfS2XDhOyeF9DjSv9JWtu
 ataSssHHC+KujzHi8irzfj03VGOEwmjLiF5x98xBKCeDyc7Xe6UR4Xx0ys5nTokWfuudP2fg52X
 ZkzVjtFgYtLORxxzzq+sRSo6VcmyLoDUJpUcEj5CTGQoPzwkg3nxPaOTr881ttMlkNxyJK3vU6J
 1EY0ZFtXEYn4Q5nTMnY5RvvgGhc5Yi4qYQlQhsULoU5MI+lAMMnIOfv+AgHNMPOZiICI3/9kVvQ
 ZmkOyzyuFEkqcIWr1obGKfMx98X7RjgypBMbSeaoBbF2HoFR9ifnQFhdOnIyw8CUo0ygn0ngEGi
 +bxJdTJhquxiTLk37W5yOMETZKY5Zw4WqWEKsJzNG0CHt6imHEh1TA2NtmkN1hM3sg9TMg2tGom
 fAu7RGKDxTAb0fgGgRBP3O7qqAT/9WJxwueQKsqTKwUhN2Fh2xfvl4u/abBVvJg8ZeOr
X-Received: by 2002:a05:7300:f692:b0:38a:cbdb:3695 with SMTP id
 5a478bee46e88-38b27896b1dmr52526627eec.8.1798848253674; 
 Fri, 01 Jan 2027 16:04:13 -0800 (PST)
Received: from [192.168.10.140] ([180.233.125.199])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d2c04302asm74780548eec.13.2027.01.01.16.04.11
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 01 Jan 2027 16:04:13 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
X-Google-Original-From: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <a838c192-126c-4b29-9947-143dacf9b254@linaro.org>
Date: Sat, 2 Jan 2027 11:04:08 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 00/18] PPC PR for 2027-01-02
To: Harsh Prateek Bora <harshpb@linux.ibm.com>, qemu-devel@nongnu.org
References: <20270101190322.26493-20-harshpb@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <20270101190322.26493-20-harshpb@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132a;
 envelope-from=richard.henderson@linaro.com; helo=mail-dy1-x132a.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 1/2/27 06:03, Harsh Prateek Bora wrote:
> The following changes since commit a8576ec53c3204c6335270e7b71270da272bf56a:
> 
>    Merge tag 'hw-misc-20261229' ofhttps://github.com/philmd/qemu into staging (2026-12-30 06:48:10 +1100)
> 
> are available in the Git repository at:
> 
>    https://gitlab.com/harshpb/qemu.git tags/pull-ppc-for-12.0-20270102
> 
> for you to fetch changes up to c3e8e4bc3e1dbec22221a2da85908c3c0add77a9:
> 
>    docs/system/ppc: Add Power12 to the pseries supported processors (2027-01-01 22:43:00 +0530)
> 
> ----------------------------------------------------------------
> PPC PR for 12.0
> - Add base enablement for Power12 CPU
> - Removal of deprecated pseries 5.x
> - Misc fixes across multiple ppc subsystems

Applied, thanks.

r~

