Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0DCD606A683
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 16:01:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=R4sduWS9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiZd8-00058c-Oa; Tue, 29 Dec 2026 11:00:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiZcw-00057w-Ic
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 11:00:42 -0500
Received: from msg-1.mailo.com ([213.182.54.11] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiZct-0001tX-RX
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 11:00:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798560035; bh=GvzVXKCX2pLTSbfiwM9V5jN31p1v+H+GHfLYeFWxlZs=;
 h=X-EA-Auth:Message-ID:Date:MIME-Version:Subject:To:Cc:References:
 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
 b=R4sduWS9jLkoqW1+8ukymrZKCebQN8FFW+nag6fH2OcvuuboOZGHt3OnH2lgTACjf
 p+b0kIpz/Iz7i54ancwUf8Zut+LofMGULhlRo8WPwYfaKnucRowHoo5HO/hw8w/Ah1
 +wH1llbQsVK6v7xQ7pZwO9qC87pz4+Z17BNqYrvE=
Received: by be1-8.in.mailobj.net [192.168.91.18] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 17:00:35 +0100 (CET)
X-EA-Auth: rZTffIW1jNnxyW9vT5uyDb5v8yXAXZxRc60ZHGrq+1jjRVwrsicoaQ3PRr+t973km4erJTCKmP3QDMmh1cI0zhiNsFloca5y
Message-ID: <c576bb90-1e75-47c6-8fb5-3dd8b2547e61@mailo.com>
Date: Tue, 29 Dec 2026 17:00:35 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: Emulating Solaris 10 on SPARC64 sun4u
Content-Language: en-US
To: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, jasper.lowell@bt.com,
 qemu-devel@nongnu.org
Cc: atar4qemu@gmail.com, "aivars.kalvans@gmail.com" <aivars.kalvans@gmail.com>
References: <CWXP123MB2262B6F3159B7AA7AB010F4183020@CWXP123MB2262.GBRP123.PROD.OUTLOOK.COM>
 <f0f00ecd-1989-9bc1-02e0-8a9b4819f051@ilande.co.uk>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@mailo.com>
In-Reply-To: <f0f00ecd-1989-9bc1-02e0-8a9b4819f051@ilande.co.uk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.11; envelope-from=philmd@mailo.com;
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 9/2/20 12:26, Mark Cave-Ayland wrote:
> On 05/02/2020 06:31, jasper.lowell@bt.com wrote:
> 
>> I'm currently working towards emulating Solaris 10 on sun4u.
>>
>>   
>>
>> The Solaris 10 ISO image I am attempting to boot is the one from the Oracle
>>
>> download page at
>> https://www.oracle.com/solaris/solaris10/downloads/solaris10-get-jsp-downloads.html.
>>
>> Image: sol-10-u11-ga-sparc-dvd.iso
>>
>> MD5:   53e8b066f7f250ce2fd2cef063f8072b


>> Are there any leads that I can follow up on for why the serial console becomes
>> unresponsive
>>
>> on Solaris 10?
> 
> It has been a while since I've looked at booting Solaris >= 10 but certainly the
> messages above about set_features and the frozen console suggest that something is
> going amiss with interrupt routing, although since Linux and NetBSD were fine the
> last time I ran my OpenBIOS release tests then Solaris must be doing something
> different here.
> 
> Note that the serial interrupts are routed from the ebus into sabre so the first
> thing to check would be that the end-to-end routing from device to CPU looks correct
> when using Solaris.

FYI Aivars made vibe progress here:
https://lore.kernel.org/qemu-devel/CAC2VC9j_V3OVKfWdqom6uX+mquBrk4o6frbhro=15s7-xLazHg@mail.gmail.com/



