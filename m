Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3889606A33A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 21:27:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=kUIxxweB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg7Nv-0000jn-QA; Tue, 22 Dec 2026 16:27:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xg7Nm-0000i9-3l
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 16:26:58 -0500
Received: from msg-2.mailo.com ([213.182.54.12] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xg7Nk-0000Sz-Lg
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 16:26:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1797974811; bh=b8z/PMHznLhC+l6OH5OoE5EBJSdONjTi51+gL3QcWqE=;
 h=X-EA-Auth:Message-ID:Date:MIME-Version:Subject:From:To:Cc:
 References:In-Reply-To:Content-Type:Content-Transfer-Encoding;
 b=kUIxxweBACI9Ir9Oezw0StVNt0bzE/Szgn8GQjxhN2Rx5zAA06LAhvJNM8H1mRH47
 YP0zLzbxhkAeEnJFkrn44jdKKdonRXaKc2i+8v7l4wAM4bIhQrEcbz/2K9wg7Uo5pO
 0idSrgpI6XdjPOJsxRA3s+6aWX9tOlIdxGNRC5Mk=
Received: by be1-2.in.mailobj.net [192.168.91.12] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 22 Dec 2026 22:26:51 +0100 (CET)
X-EA-Auth: lpkXhN4YTmjcs1zLXSocUtlqP7heYxH7yXRRdB9UmVGFJDvHJ5jXlvTBngYjCuVg+Ud/vq58dC/eBZ47OJPGxxlHzGjGOvnR
Message-ID: <a5cef650-522d-45c7-844c-626ff6631ca1@mailo.com>
Date: Tue, 22 Dec 2026 22:26:50 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v2 02/13] hw/i2c: pca954x: Do not overwrite
 DeviceState::id in realize
Content-Language: en-US
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Markus Armbruster <armbru@pond.sub.org>,
 =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
References: <20261222212318.14753-1-philmd@mailo.com>
 <20261222212318.14753-3-philmd@mailo.com>
In-Reply-To: <20261222212318.14753-3-philmd@mailo.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.12; envelope-from=philmd@mailo.com;
 helo=mailo.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_PASS=-0.001,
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 22/12/26 22:23, Philippe Mathieu-DaudÃ© wrote:
> From: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
> 
> DeviceState::id is owned by qdev_set_id() and freed in device_finalize().
> Overwriting d->id unconditionally in pca954x_realize() leaks the
> previously allocated ID string whenever the device is instantiated via
> -device or device_add with an explicit id, and breaks QOM/qdev ID
> lookup.
> 
> Drop the manual d->id assignment. The "name" property only fed
> it: as it is now deprecated, keep it, but warn and ignore it.
> 
> Cc: qemu-stable@nongnu.org
> Fixes: 065177eeceff ("hw/i2c: add pca954x i2c-mux switch")

Isn't it 29770e09e4c8? If so:

Fixes: 29770e09e4c8 ("hw/i2c: Enable an id for the pca954x devices")

> Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
> [PMD: keep the deprecated "name" property, warn and ignore it]
> Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
> ---
>   docs/about/deprecated.rst |  4 ++--
>   hw/i2c/i2c_mux_pca954x.c  | 10 +++++-----
>   2 files changed, 7 insertions(+), 7 deletions(-)




