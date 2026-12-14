Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797235784;
	b=ifBWpjr4i5Yo1+49wdAKK6naF20NawrFQSFR3dQgqmMJ0CC7OQ2VF7gcQBqZpvWynPEh
	 yzl9ULqReKLmMogNkR1PnCdFmxbVPx7Mq16Z6VySbMaGbG21YDF2uelLj0Wlb7Sf/efkV
	 C2N/5xUPFWt9dYLBMBB9+kxHk4IzGiqecOYw6fOHLnPZ22fiUYF/Zu9zY58EeuTRMdTXH
	 NvXLLYXC4cAnzoUdizOiY6rvS2mMI98SvUyAoLAXt7ldT2JkPoJVr33PJIF9VAcPsk/l9
	 h4LS51mxrbeWFaoBa6/I8630oLbQ0YU9fysJmxMoiuJefMT8GDv80DRBX+HKI7NFrqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235784;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Score:
	 X-Spamd-Result:X-Spam-Level;
	bh=bzBtJIWGCfk3u36vVN1QX496l5unTSI/YJJcOzpLOUM=;
	b=R63DQne1NWljT4PLvIhgCLDUbUW7uLCuduHwP6eiSDWbLfUxQK5CWT4GnW0p/ITThnt0
	 RzMV4km9x+Wzz6yuLYqA/4o/gEmkbqPJvJ68DsdAIGbuaG8gYp/digOHH8p+dSv9A+ExI
	 5AtqL+0upjoVE5c4nWmCe0Tyi/3dF94LTtNB3qeKQGSjoymMjQuHGMVSiF02txFmO1k3w
	 Psj4ywLvDuhbDsSqNye1ECQ2yn8Ga3TpauLGFnt0HY28Vgwo+XmNKgVIw83CTFQNAdDCY
	 Ev0wQ5wtNEJmQqySgZtG77SY5/Vf9U52re38DU9WelNWalg3AHHtwBkYhSuDLjBzZ4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=o9uL00rV;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=w5qRQvMs;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ApCws4J2;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="r/dNLAR6";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36239606A31D;
	Mon, 14 Dec 2026 08:09:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36239606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=o9uL00rV;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=w5qRQvMs;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ApCws4J2;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=r/dNLAR6
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 5F98E221C0;
	Mon, 14 Dec 2026 08:09:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797235778; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bzBtJIWGCfk3u36vVN1QX496l5unTSI/YJJcOzpLOUM=;
	b=o9uL00rV6lDYDz/GcJNhsRb9mOisJ10V13ouCmcJyUYu3rSRvdcQoLMk2uKMO55CKcWBeq
	2thE55bNzrQRb8CuK0joE9bsu/rqyz4QUUFjOHnGoXqzkm6JJxZyQ+xka0oOBVrZGmajwm
	JxkEIRzBJNACRk9lWVw/R8p74nXVRhQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797235778;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bzBtJIWGCfk3u36vVN1QX496l5unTSI/YJJcOzpLOUM=;
	b=w5qRQvMsB4OWAgXqTdCOncElnsipEckjkR6Lf6ztc5PVhXlPWy2ghMvRmIXMyJoCeki+qF
	9Y/MhW+g1dnKMXBw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797235777; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bzBtJIWGCfk3u36vVN1QX496l5unTSI/YJJcOzpLOUM=;
	b=ApCws4J2M1iVG831L6IwRLTCePO//jFMVimY5s867vi3/ZfWOfdaIvWlnHOXrgWuq4oug8
	D0QVnuiG6uto7D9n52I2ftDnzGKCIGYVc/5cGboh1vWn2ZL8c8lI+mfobZuQCsUI21eHFK
	U6q7ORnqsCCGFIm2MsEpIH+ix9nLEhM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797235777;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bzBtJIWGCfk3u36vVN1QX496l5unTSI/YJJcOzpLOUM=;
	b=r/dNLAR63QawKDM6QIAZpolw3COe/rHym3wqwMRMLKuwuG91ilFKlDK5Z7Ef8pNj4FUgYG
	l9s65AJRmdZYu1AQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 874421344F;
	Mon, 14 Dec 2026 08:09:36 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id +G0FF0CkH2sECAAAD6G6ig
	(envelope-from <hare@suse.de>); Mon, 14 Dec 2026 08:09:36 +0000
Message-ID: <c5f5850d-00f4-4c78-9c8d-645e74a81527@suse.de>
Date: Mon, 14 Dec 2026 09:09:36 +0100
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 08/15] nvme: parse dhchap keys during option parsing
To: Martin Belanger <martin.nvme.dev@gmail.com>,
 Hannes Reinecke <hare@kernel.org>, Keith Busch <kbusch@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
 Eric Biggers <ebiggers@kernel.org>, David Howells <dhowells@redhat.com>,
 Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261208-dhchap-keyring-v4-v8-8-78b559207d47@kernel.org>
 <49dfb23a-4f22-464b-84e3-849755d4171d@gmail.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <49dfb23a-4f22-464b-84e3-849755d4171d@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Flag: NO
X-Spam-Score: -11.79
X-Spamd-Result: default: False [-11.79 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TAGGED_RCPT(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[20];
	FREEMAIL_TO(0.00)[gmail.com,kernel.org,kernel.dk,lst.de,grimberg.me,nvidia.com,redhat.com,lwn.net,linuxfoundation.org,infradead.org];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email]
X-Spam-Level: 

On 12/10/26 4:39 PM, Martin Belanger wrote:
> 
> 
> On 12/8/26 07:21, Hannes Reinecke wrote:
>> --- a/Documentation/ABI/stable/sysfs-nvme
>> +++ b/Documentation/ABI/stable/sysfs-nvme
>> @@ -166,7 +166,9 @@ Description:
>>   What:                /sys/class/nvme/nvmeX/dhchap_secret
>> +What:                /sys/class/nvme/nvmeX/dhchap_key
>>   What:                /sys/class/nvme/nvmeX/dhchap_ctrl_secret
>> +What:                /sys/class/nvme/nvmeX/dhchap_ctrl_key
>>   Date:                June 2022
>>   KernelVersion:       6.0
> 
> Hannes,
> 
> I would like to come back to the names of dhchap_key and
> dhchap_ctrl_key.
> 
> They are new ABI, and the file is Documentation/ABI/stable. After the
> merge, the names cannot change any more. Before the merge, a rename
> costs nothing.
> 
> I see two reasons to use kxchap_key and kxchap_ctrl_key:
> 
> - Base 2.4 renamed DH-HMAC-CHAP to KX-HMAC-CHAP. New attributes should
>    use the current name.
> - nvmet configfs already has dhchap_key and dhchap_ctrl_key, and there
>    they hold the secret itself. In host sysfs, the same names would
>    hold the key serial. The same name with two meanings will confuse
>    users.
> 
> The existing dhchap_secret and dhchap_ctrl_secret attributes keep
> their names, of course.
> 
I've already updated the patches to use the 'kxchep_key' and
'kxchap_ctrl_key'. These attributes act purely on key serial
numbers, ie they print out the key serial number and a key
serial number can be written to them.
'kxchap_key' and 'dhchap_secrat' are exclusive; the latter
is the default/compat 'raw key'; when set updates to 'kxchap_key'
will be errored out, and when 'kxchap_key' is set writes to
'dhchap_secret' are errored out.

That also means that I'll be adding new 'connect' arguments
'kxchap_key' and 'kxchap_ctrl_key', so nvme-cli will need to
be updated.

The current plan is also to leave the translation from key
serial to key description over to nvme-cli / nvme-keysd.
I can add a compat mode to display the key description
in dhchap_key if needed, though.

> Also, the new attributes are added to the existing dhchap_secret
> entry. That entry has "Date: June 2022" and "KernelVersion: 6.0", so
> the documentation says that the new attributes exist since 6.0. A
> separate entry for the new attributes would give them the correct
> date and kernel version.
> 
Yes, sashiko already complained. Will be fixed with the next
round.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
